import SwiftUI
import SwiftData

struct RestaurantKitchenBoard: View {
    let tables: [DiningTable]
    let orders: [CommerceOrder]
    let lines: [OrderLine]
    let advance: ([OrderLine], Prep, DiningTable, CommerceOrder) -> Void
    @Query private var accounts: [Account]
    @Environment(\.dynamicTypeSize) private var textSize
    private enum Filter: String, CaseIterable {
        case queue = "À préparer"
        case ready = "Prêts"
        case served = "Servis"

        var phases: [Prep] {
            switch self {
            case .queue: [.received, .cooking]
            case .ready: [.ready]
            case .served: [.served]
            }
        }
    }
    @State private var selectedFilter = Filter.queue
#if DEBUG && targetEnvironment(simulator)
    @Environment(\.coviSimulatorDiagnostics) private var diagnostics
#endif

    init(tables: [DiningTable], orders: [CommerceOrder], lines: [OrderLine],
         advance: @escaping ([OrderLine], Prep, DiningTable, CommerceOrder) -> Void) {
        self.tables = tables
        self.orders = orders
        self.lines = lines
        self.advance = advance
    }

    private struct Ticket: Identifiable {
        let table: DiningTable
        let order: CommerceOrder
        let lines: [OrderLine]
        var id: UUID { order.id }
        var firstSentAt: Date? { lines.compactMap(\.sentAt).min() }
    }

    var body: some View {
        let active = Dictionary(grouping: orders.filter { $0.state == .accepted }, by: \.id)
        let byOrder = Dictionary(grouping: lines, by: \.orderID)
        let byFilter = Dictionary(uniqueKeysWithValues: Filter.allCases.map { option in
            (option, tickets(for: option, active: active, byOrder: byOrder))
        })
        let visible = byFilter[selectedFilter] ?? []
        let counts = byFilter.mapValues(\.count)
        let activeTicketCount = Set(((byFilter[.queue] ?? []) + (byFilter[.ready] ?? [])).map(\.id)).count
        VStack(alignment: .leading, spacing: 14) {
            if textSize.isAccessibilitySize {
                activeTicketsBadge(activeTicketCount)
                filterMenu(counts)
            } else {
                HStack(spacing: 8) {
                    ForEach(Filter.allCases, id: \.self) { option in
                        filter(option, count: counts[option] ?? 0)
                    }
                }
            }
            if visible.isEmpty {
                ContentUnavailableView("Aucun ticket", systemImage: "checkmark.circle",
                    description: Text("Les tickets de cet état apparaissent ici."))
            } else {
                LazyVStack(spacing: 10) {
                    ForEach(visible) { ticket in
                        ticketCard(ticket)
                    }
                }
            }
        }
        .toolbar {
            if !textSize.isAccessibilitySize {
                ToolbarItem(placement: .topBarTrailing) {
                    activeTicketsBadge(activeTicketCount)
                }
            }
        }
#if DEBUG && targetEnvironment(simulator)
        .task {
            if let diagnostics, [.restaurantKitchen, .restaurantKitchenReady].contains(diagnostics.scenario) {
                if diagnostics.scenario == .restaurantKitchenReady { selectedFilter = .ready }
                await diagnostics.signalAfterPresentation()
            }
        }
#endif
    }

    private func activeTicketsBadge(_ count: Int) -> some View {
        COVIBadge(title: count == 1 ? "1 ticket actif" : "\(count) tickets actifs")
            .accessibilityIdentifier("kitchen-active-ticket-count")
    }

    private func tickets(for filter: Filter, active: [UUID: [CommerceOrder]],
                         byOrder: [UUID: [OrderLine]]) -> [Ticket] {
        tables.compactMap { table -> Ticket? in
            guard let id = table.activeSessionID, let order = active[id]?.first,
                  order.tableID == table.id, order.establishmentID == table.establishmentID else { return nil }
            let matching = (byOrder[id] ?? []).filter { line in
                filter.phases.contains { $0.rawValue == line.preparation }
            }
            guard !matching.isEmpty else { return nil }
            return Ticket(table: table, order: order, lines: matching)
        }.sorted { lhs, rhs in
            let left = lhs.firstSentAt ?? .distantFuture
            let right = rhs.firstSentAt ?? .distantFuture
            return left == right
                ? lhs.table.label.localizedStandardCompare(rhs.table.label) == .orderedAscending
                : left < right
        }
    }

    private func filter(_ option: Filter, count: Int) -> some View {
        let selected = option == selectedFilter
        return Button { selectedFilter = option } label: {
            Text(filterTitle(option, count: count))
                .font(.subheadline.weight(.semibold))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 5).padding(.vertical, 8)
                .frame(maxWidth: .infinity, minHeight: 44)
                .foregroundStyle(selected ? .white : COVITheme.navy)
                .background(selected ? COVITheme.navy : .white, in: Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(selected ? .isSelected : [])
    }

    private func filterMenu(_ counts: [Filter: Int]) -> some View {
        let selection = filterTitle(selectedFilter, count: counts[selectedFilter] ?? 0)
        return Menu {
            Picker("État des tickets", selection: $selectedFilter) {
                ForEach(Filter.allCases, id: \.self) { option in
                    Text(filterTitle(option, count: counts[option] ?? 0)).tag(option)
                }
            }
        } label: {
            HStack(spacing: 8) {
                Text(selection)
                    .font(.subheadline.weight(.semibold))
                    .fixedSize(horizontal: false, vertical: true)
                Spacer(minLength: 0)
                Image(systemName: "chevron.down")
                    .font(.system(size: 16, weight: .semibold))
                    .accessibilityHidden(true)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .frame(minHeight: 44)
            .foregroundStyle(.white)
            .background(COVITheme.navy, in: RoundedRectangle(cornerRadius: 14))
        }
        .accessibilityLabel("État des tickets")
        .accessibilityValue(selection)
    }

    private func filterTitle(_ option: Filter, count: Int) -> String {
        "\(option.rawValue) (\(count))"
    }

    private func ticketCard(_ ticket: Ticket) -> some View {
        TimelineView(.periodic(from: .now, by: 60)) { context in
            let phases = selectedFilter.phases
            let linesByPhase = Dictionary(grouping: ticket.lines, by: \.preparation)
            let pending = linesByPhase[Prep.received.rawValue] ?? []
            let oldest = pending.compactMap(\.sentAt).min()
            let urgent = oldest.map { context.date.timeIntervalSince($0) >= 600 } ?? false
            let visiblePhases = phases.filter { linesByPhase[$0.rawValue] != nil }
            let headingPhase = visiblePhases.count == 1 ? visiblePhases.first : nil
            COVICard {
                VStack(alignment: .leading, spacing: 6) {
                    let headingLayout = textSize.isAccessibilitySize
                        ? AnyLayout(VStackLayout(alignment: .leading, spacing: 6))
                        : AnyLayout(HStackLayout(alignment: .center, spacing: 8))
                    headingLayout {
                        ticketHeading(ticket, compact: !textSize.isAccessibilitySize)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        if let headingPhase {
                            phaseBadge(headingPhase, startedAt: phaseStart(headingPhase,
                                lines: linesByPhase[headingPhase.rawValue] ?? []), now: context.date)
                                .fixedSize(horizontal: !textSize.isAccessibilitySize, vertical: true)
                        }
                    }
                    ForEach(visiblePhases, id: \.self) { phase in
                        let current = linesByPhase[phase.rawValue] ?? []
                        if phase != visiblePhases.first { Divider() }
                        ticketSection(ticket, lines: current, phase: phase, showsBadge: headingPhase == nil,
                                      now: context.date, urgent: urgent)
                    }
                }
                .foregroundStyle(COVITheme.navy)
            }
            .overlay {
                if urgent {
                    RoundedRectangle(cornerRadius: COVITheme.Metrics.cardRadius)
                        .strokeBorder(COVITheme.warning, lineWidth: 1.5)
                        .allowsHitTesting(false)
                }
            }
        }
    }

    private func ticketSection(_ ticket: Ticket, lines: [OrderLine], phase: Prep, showsBadge: Bool,
                               now: Date, urgent: Bool) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            if showsBadge {
                phaseBadge(phase, startedAt: phaseStart(phase, lines: lines), now: now)
            }
            if textSize.isAccessibilitySize {
                ForEach(lines) { line in
                    Text("\(line.quantity) × \(dishName(line))")
                        .font(.subheadline)
                }
            } else {
                Text(lines.map { "\($0.quantity) × \(dishName($0))" }.joined(separator: " + "))
                    .font(.subheadline)
                    .lineLimit(2)
                    .minimumScaleFactor(0.82)
            }
            if phase != .served {
                ticketActions(ticket, lines: lines, phase: phase, urgent: urgent && phase == .received)
            }
        }
    }

    private func ticketHeading(_ ticket: Ticket, compact: Bool) -> some View {
        HStack(spacing: 9) {
            Image(systemName: "fork.knife")
                .font(.system(size: 18, weight: .semibold))
                .frame(width: compact ? 30 : 35, height: compact ? 30 : 35)
                .background(COVITheme.champagne, in: RoundedRectangle(cornerRadius: 9))
                .accessibilityHidden(true)
            if compact {
                let name = accounts.first(where: { $0.id == ticket.order.createdByID })?.fullName
                (Text(ticket.table.label).fontWeight(.semibold) +
                    Text(name.flatMap { $0.isEmpty ? nil : " · \($0)" } ?? ""))
                    .font(.subheadline)
                    .lineLimit(1)
                    .minimumScaleFactor(0.78)
                    .accessibilityAddTraits(.isHeader)
            } else {
                VStack(alignment: .leading, spacing: 3) {
                    Text(ticket.table.label).font(.headline)
                        .accessibilityAddTraits(.isHeader)
                    if let name = accounts.first(where: { $0.id == ticket.order.createdByID })?.fullName,
                       !name.isEmpty {
                        Text("Ouverte par \(name)").font(.caption).foregroundStyle(COVITheme.secondaryText)
                    }
                }
            }
        }
    }

    private func phaseStart(_ phase: Prep, lines: [OrderLine]) -> Date? {
        switch phase {
        case .received: lines.compactMap(\.sentAt).min()
        case .cooking, .ready: lines.compactMap(\.preparationChangedAt).min()
        case .served: nil
        }
    }

    @ViewBuilder private func phaseBadge(_ phase: Prep, startedAt: Date?, now: Date) -> some View {
        let age = startedAt.map { " · \(Int(min(max(0, now.timeIntervalSince($0) / 60), 99_999))) min" } ?? ""
        switch phase {
        case .received:
            badge("Reçu" + age, tint: COVITheme.warningTint, color: COVITheme.warning)
        case .cooking:
            badge("Pris en charge" + age, tint: COVITheme.blue.opacity(0.12), color: COVITheme.blue)
        case .ready:
            badge("Prêt" + age, tint: COVITheme.successTint, color: COVITheme.success)
        case .served:
            badge("Servi", tint: COVITheme.champagne, color: COVITheme.navy)
        }
    }

    private func badge(_ title: String, tint: Color, color: Color) -> some View {
        Text(title)
            .font(.caption.weight(.semibold))
            .foregroundStyle(color)
            .padding(.horizontal, 8).padding(.vertical, 4)
            .background(tint, in: Capsule())
    }

    private func ticketActions(_ ticket: Ticket, lines: [OrderLine], phase: Prep, urgent: Bool) -> some View {
        let individualTitle = switch phase {
        case .received: "Prendre en charge"
        case .cooking: "Marquer prêt"
        case .ready, .served: "Marquer servi"
        }
        let title = switch (phase, lines.count > 1) {
        case (.cooking, true): "Tout marquer prêt"
        case (.ready, true): "Tout marquer servi"
        default: individualTitle
        }
        let layout = textSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .trailing, spacing: 5)) : AnyLayout(HStackLayout(spacing: 8))
        return layout {
            if urgent {
                badge("Urgent", tint: COVITheme.warningTint, color: COVITheme.warning)
            }
            if lines.count > 1 {
                Menu {
                    ForEach(lines) { line in
                        Button("\(individualTitle) · \(line.quantity) × \(dishName(line))") {
                            advance([line], phase, ticket.table, ticket.order)
                        }
                    }
                } label: {
                    Image(systemName: "ellipsis.circle")
                        .font(.title3)
                        .frame(width: 44, height: 44)
                }
                .accessibilityLabel("Actions par ligne")
            }
            Button(title) { advance(lines, phase, ticket.table, ticket.order) }
                .font(.subheadline.weight(.semibold))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 12)
                .frame(minHeight: 44)
                .foregroundStyle(phase == .cooking ? COVITheme.navy : .white)
                .background(phase == .ready ? COVITheme.success : phase == .cooking ? COVITheme.champagne : COVITheme.navy,
                            in: RoundedRectangle(cornerRadius: 11))
                .buttonStyle(.plain)
        }
        .frame(maxWidth: .infinity, alignment: .trailing)
    }

    private func dishName(_ line: OrderLine) -> String { line.dishName ?? "Article" }
}
