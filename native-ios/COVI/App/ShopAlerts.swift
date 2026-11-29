import SwiftUI
import SwiftData

struct COVIAlertItem: Identifiable, Equatable {
    let id: String
    let symbol: String
    let title: String
    let detail: String
}

enum COVIAlertSnapshot {
    @MainActor
    static func make(shop: Establishment, items: [CatalogItem], orders: [CommerceOrder],
                     lines: [OrderLine], visits: [SalonVisit], events: [OutboxEvent],
                     now: Date = .now) -> [COVIAlertItem] {
        var alerts: [COVIAlertItem] = []
        let failedTransfers = events.filter {
            $0.establishmentID == shop.id && ($0.state == .conflict || $0.state == .failed)
        }
        if !failedTransfers.isEmpty {
            alerts.append(.init(id: "sync", symbol: "icloud.slash",
                title: count(failedTransfers.count, singular: "opération à vérifier", plural: "opérations à vérifier"),
                detail: "Synchronisation · vos données locales sont conservées"))
        }

        switch shop.kind {
        case .boutique:
            let goods = items.filter { $0.establishmentID == shop.id && !$0.isService }
            let invalid = goods.filter {
                $0.stockOnHand < 0 || $0.stockReserved < 0 ||
                    $0.stockReserved > $0.stockOnHand || $0.priceMinor < 0
            }
            if !invalid.isEmpty {
                alerts.append(.init(id: "boutique-inventory", symbol: "exclamationmark.triangle",
                    title: count(invalid.count, singular: "inventaire incohérent", plural: "inventaires incohérents"),
                    detail: "Stock · recomptage nécessaire"))
            }
            let invalidIDs = Set(invalid.map(\.id))
            let low = goods.filter {
                !$0.soldOut && !invalidIDs.contains($0.id) && $0.stockOnHand - $0.stockReserved <= 2
            }
            if !low.isEmpty {
                alerts.append(.init(id: "boutique-low-stock", symbol: "shippingbox",
                    title: count(low.count, singular: "article en stock faible", plural: "articles en stock faible"),
                    detail: low.first.map { "\($0.title) · \($0.stockOnHand - $0.stockReserved) disponible(s)" }
                        ?? "Stock à contrôler"))
            }

        case .restaurant:
            let activeOrderIDs = Set(orders.filter {
                $0.establishmentID == shop.id && $0.state == .accepted
            }.map(\.id))
            let activeLines = lines.filter { activeOrderIDs.contains($0.orderID) }
            let ready = Set(activeLines.filter { $0.preparation == Prep.ready.rawValue }.map(\.orderID))
            if !ready.isEmpty {
                alerts.append(.init(id: "restaurant-ready", symbol: "bell.badge",
                    title: count(ready.count, singular: "ticket prêt", plural: "tickets prêts"),
                    detail: "Cuisine · prêt à servir"))
            }
            let urgent = Set(activeLines.filter {
                $0.preparation == Prep.received.rawValue &&
                    ($0.sentAt.map { now.timeIntervalSince($0) >= 600 } ?? false)
            }.map(\.orderID))
            if !urgent.isEmpty {
                alerts.append(.init(id: "restaurant-urgent", symbol: "clock",
                    title: count(urgent.count, singular: "ticket en attente", plural: "tickets en attente"),
                    detail: "Cuisine · reçu depuis au moins 10 min"))
            }

        case .salon:
            let overdue = visits.filter { $0.shop == shop.id && $0.isOpen && $0.end <= now }
            if !overdue.isEmpty {
                alerts.append(.init(id: "salon-overdue", symbol: "calendar",
                    title: count(overdue.count, singular: "rendez-vous à clôturer", plural: "rendez-vous à clôturer"),
                    detail: "Agenda · prestation terminée sans encaissement ni absence"))
            }
        }
        return alerts
    }

    private static func count(_ value: Int, singular: String, plural: String) -> String {
        "\(value) \(value == 1 ? singular : plural)"
    }
}

@MainActor
struct ShopAlertButton: View {
    let shop: Establishment
    @Query private var items: [CatalogItem]
    @Query private var orders: [CommerceOrder]
    @Query private var lines: [OrderLine]
    @Query private var visits: [SalonVisit]
    @Query private var events: [OutboxEvent]
    @Environment(\.dynamicTypeSize) private var textSize
    @State private var showingAlerts = false
#if DEBUG && targetEnvironment(simulator)
    @Environment(\.coviSimulatorDiagnostics) private var diagnostics
#endif

    init(shop: Establishment) {
        self.shop = shop
        let shopID = shop.id
        _items = Query(filter: #Predicate<CatalogItem> { $0.establishmentID == shopID })
        _orders = Query(filter: #Predicate<CommerceOrder> { $0.establishmentID == shopID })
        _visits = Query(filter: #Predicate<SalonVisit> { $0.shop == shopID })
        _events = Query(filter: #Predicate<OutboxEvent> { $0.establishmentID == shopID })
    }

    private var alerts: [COVIAlertItem] {
        COVIAlertSnapshot.make(shop: shop, items: items, orders: orders,
            lines: lines, visits: visits, events: events)
    }

    var body: some View {
        Button { showingAlerts = true } label: {
            Image(systemName: alerts.isEmpty ? "bell" : "bell.badge.fill")
                .font(.system(size: 18, weight: .medium))
                .frame(width: textSize.isAccessibilitySize ? 44 : 36,
                       height: textSize.isAccessibilitySize ? 44 : 36)
                .background(COVITheme.champagne.opacity(0.65), in: Circle())
        }
        .buttonStyle(.plain)
        .foregroundStyle(COVITheme.navy)
        .accessibilityLabel("Alertes")
        .accessibilityValue(alerts.isEmpty ? "Aucune alerte" :
            (alerts.count == 1 ? "1 alerte" : "\(alerts.count) alertes"))
        .sheet(isPresented: $showingAlerts) {
            NavigationStack {
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        if alerts.isEmpty {
                            ContentUnavailableView("Aucune alerte", systemImage: "checkmark.circle",
                                description: Text("Les alertes de cet établissement apparaîtront ici."))
                        } else {
                            ForEach(alerts) { alert in
                                COVICard {
                                    COVIIconRow(symbol: alert.symbol, title: alert.title,
                                                detail: alert.detail, accessory: nil)
                                }
                            }
                        }
                    }
                    .padding(18)
                }
                .background(COVIBackdrop())
                .navigationTitle("Alertes")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Fermer") { showingAlerts = false }
                    }
                }
            }
        }
#if DEBUG && targetEnvironment(simulator)
        .task {
            guard let diagnostics, diagnostics.scenario == .shopAlerts,
                  diagnostics.shop.id == shop.id else { return }
            showingAlerts = true
            await diagnostics.signalAfterPresentation()
        }
#endif
    }
}
