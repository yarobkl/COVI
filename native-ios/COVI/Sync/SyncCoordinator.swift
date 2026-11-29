import CloudKit
import SwiftData
import SwiftUI

enum SyncFault: Error { case invalidEvent, journalChanged, accountChanged }

@Model final class SyncCheckpoint {
    @Attribute(.unique) var shopID: UUID
    var cloudUser: String
    var token: Data?
    init(shopID: UUID, cloudUser: String) {
        self.shopID = shopID
        self.cloudUser = cloudUser
    }
}

struct ShopChange: Codable {
    enum Kind: String, Codable { case rename, refund }
    let kind: Kind
    let owner: UUID
    let shop: UUID
    let entity: UUID
    let revision: Int64
    let name: String?
    let amount: Int64?
    let date: Date
}

@MainActor enum SyncCoordinator {
    static func history(_ shop: UUID, _ context: ModelContext) throws -> [OutboxEvent] {
        try context.fetch(FetchDescriptor<OutboxEvent>(predicate: #Predicate {
            $0.establishmentID == shop && $0.eventType == "shop.v1"
        }, sortBy: [SortDescriptor(\.createdAt)]))
    }

    /// Caller saves the domain mutation and this event together.
    static func enqueue(_ kind: ShopChange.Kind, shop: Establishment, payment: PaymentRecord? = nil,
                        in context: ModelContext) throws {
        let entity = payment?.id ?? shop.id
        let changes = try history(shop.id, context).filter { $0.entityID == entity }
        let revision = try changes.map { try JSONDecoder().decode(ShopChange.self, from: $0.payloadJSON).revision }.max() ?? 0
        guard revision < Int64.max else { throw SyncFault.invalidEvent }
        let change = ShopChange(kind: kind, owner: shop.ownerID, shop: shop.id, entity: entity,
                                revision: revision + 1, name: kind == .rename ? shop.name : nil,
                                amount: payment?.amountMinor, date: .now)
        context.insert(OutboxEvent(establishmentID: shop.id, entityID: entity, eventType: "shop.v1",
                                   payloadJSON: try JSONEncoder().encode(change)))
    }

    static func cycle(shop: Establishment, context: ModelContext) async throws {
        let cloud = CloudKitAdapter(owner: shop.ownerID, shop: shop.id)
        let identity = try await cloud.container.userRecordID().recordName
        try Task.checkCancellation()
        let id = shop.id
        let checkpoints = try context.fetch(FetchDescriptor<SyncCheckpoint>(predicate: #Predicate { $0.shopID == id }))
        let checkpoint = checkpoints.first ?? SyncCheckpoint(shopID: id, cloudUser: identity)
        guard checkpoint.cloudUser == identity else { throw SyncFault.accountChanged }
        if checkpoints.isEmpty { context.insert(checkpoint); try context.save() }
        try await cloud.prepare()
        for event in try history(id, context) where event.state == .pending {
            try Task.checkCancellation()
            try await cloud.push(id: event.id, bytes: event.payloadJSON)
            try Task.checkCancellation()
            event.state = .synced
            try context.save()
        }
        while true {
            try Task.checkCancellation()
            do {
                let page = try await cloud.page(after: checkpoint.token)
                try Task.checkCancellation()
                do {
                    for (key, bytes) in page.events {
                        try apply(key, bytes, shop: shop, context: context)
                    }
                    checkpoint.token = page.token
                    try context.save()
                } catch { context.rollback(); throw error }
                if !page.more { return }
            } catch let error as CKError where error.code == .changeTokenExpired && checkpoint.token != nil {
                checkpoint.token = nil
                try context.save()
            }
        }
    }

    private static func apply(_ id: UUID, _ bytes: Data, shop: Establishment, context: ModelContext) throws {
        let change = try JSONDecoder().decode(ShopChange.self, from: bytes)
        guard change.shop == shop.id, change.owner == shop.ownerID, change.revision > 0 else { throw SyncFault.invalidEvent }
        let events = try history(shop.id, context)
        if let known = events.first(where: { $0.id == id }) {
            guard known.payloadJSON == bytes else { throw SyncFault.journalChanged }
            return
        }
        let event = OutboxEvent(establishmentID: shop.id, entityID: change.entity, eventType: "shop.v1", payloadJSON: bytes)
        event.id = id
        event.state = .synced
        switch change.kind {
        case .rename:
            guard change.entity == shop.id, let name = change.name, !name.isEmpty else { throw SyncFault.invalidEvent }
            let newerExists = try events.contains { row in
                let other = try JSONDecoder().decode(ShopChange.self, from: row.payloadJSON)
                return other.kind == .rename && (other.revision, row.id.uuidString) > (change.revision, id.uuidString)
            }
            if !newerExists { shop.name = name; shop.updatedAt = change.date }
        case .refund:
            guard let amount = change.amount, amount > 0 else { throw SyncFault.invalidEvent }
            let paymentID = change.entity
            let prior = try context.fetch(FetchDescriptor<Refund>(predicate: #Predicate { $0.paymentID == paymentID })).first
            if let prior {
                if prior.amountMinor != amount || prior.establishmentID != shop.id { event.state = .conflict }
            } else {
                context.insert(Refund(paymentID: paymentID, establishmentID: shop.id, ownerID: change.owner,
                                      amountMinor: amount, date: change.date))
            }
        }
        context.insert(event)
    }
}

struct ShopSyncStatus: View {
    let shop: Establishment
    @Environment(AppSession.self) private var session
    @Environment(\.modelContext) private var context
    @Environment(\.scenePhase) private var phase
    @Environment(\.dynamicTypeSize) private var textSize
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @State private var status = "Synchronisation en attente"
    @State private var showingStatus = false

    private var statusSymbol: String {
        if status.contains("à jour") { return "checkmark.icloud" }
        if status.contains("suspendue") || status.contains("bloquée") { return "icloud.slash" }
        return "arrow.triangle.2.circlepath.icloud"
    }

    private var compactStatus: String {
        if status.contains("non activé") { return "Sur cet iPhone" }
        if status.contains("à jour") { return "À jour" }
        if status.contains("suspendue") || status.contains("bloquée") { return "Sync bloquée" }
        return "Synchronisation"
    }

    var body: some View {
        Group {
            if textSize.isAccessibilitySize || horizontalSizeClass == .compact {
                Button {
                    showingStatus = true
                } label: {
                    Image(systemName: statusSymbol)
                        .font(.system(size: 18, weight: .medium))
                        .frame(width: 44, height: 44)
                        .background(COVITheme.champagne.opacity(0.65), in: Circle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel("État de la synchronisation")
                .accessibilityValue(status)
            } else {
                Button {
                    showingStatus = true
                } label: {
                    HStack(spacing: 6) {
                        Image(systemName: statusSymbol).accessibilityHidden(true)
                        Text(compactStatus)
                            .lineLimit(1)
                    }
                    .font(.caption2.weight(.medium))
                    .padding(.horizontal, 10)
                    .frame(minHeight: 36)
                    .background(COVITheme.champagne.opacity(0.65), in: Capsule())
                }
                .buttonStyle(.plain)
                .accessibilityLabel("État de la synchronisation")
                .accessibilityValue(status)
            }
        }
        .foregroundStyle(COVITheme.navy)
        .sheet(isPresented: $showingStatus) {
            NavigationStack {
                ScrollView {
                    Text(status)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(18)
                }
                .background(COVITheme.cream)
                .navigationTitle("Synchronisation")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Fermer") { showingStatus = false }
                    }
                }
            }
        }
        .task(id: "\(shop.id)-\(phase)") {
            guard phase == .active else { return }
            guard session.usesAppleAccount else {
                status = "Enregistré sur cet iPhone · iCloud non activé"
                return
            }
            var delay = 2.0
            while !Task.isCancelled {
                // Aucun polling serré : un cycle par minute au maximum en état sain.
                var wait = 60.0
                do {
                    try await CloudShopDirectory.reconcile(owner: shop.ownerID, context: context)
                    try await SyncCoordinator.cycle(shop: shop, context: context)
                    try await CloudReceiptArchive.cycle(shop: shop, context: context)
                    try await CloudExpenseLedger.cycle(shop: shop, context: context)
                    try await CloudOperationalSync.cycle(shop: shop, context: context)
                    let conflict = try SyncCoordinator.history(shop.id, context).contains { $0.state == .conflict }
                    let shopID = shop.id
                    let waiting = try context.fetchCount(FetchDescriptor<PendingExpenseVoid>(predicate: #Predicate {
                        $0.shopID == shopID
                    }))
                    status = conflict ? "Remboursement à vérifier" :
                        waiting > 0 ? "Dépenses iCloud en attente de consolidation" :
                        "Boutique, restaurant, salon et archives iCloud à jour"
                    delay = 2
                } catch is CancellationError { return }
                catch SyncFault.journalChanged {
                    status = "Conflit iCloud : vérifiez les modifications sur vos appareils"
                    wait = 60
                } catch SyncFault.accountChanged {
                    status = "Compte iCloud différent : synchronisation bloquée"
                    wait = 60
                }
                catch {
                    status = "Synchronisation suspendue · données conservées"
                    wait = max(delay, (error as? CKError)?.retryAfterSeconds ?? 0)
                    delay = min(300, delay * 2)
                }
                do { try await Task.sleep(for: .seconds(wait)) } catch { return }
            }
        }
    }
}
