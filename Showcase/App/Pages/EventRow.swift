import DbfUI
import SwiftUI

/// An event in a list, with a badge if something about it is different from the others.
struct EventRow<Badge: View>: View {
    /// The name of the event.
    private let name: LocalizedStringKey

    /// The day on which it takes place.
    private let day: LocalizedStringKey

    /// The badge.
    private let badge: Badge

    /// Describes an event.
    ///
    /// - Parameters:
    ///   - name: The name of the event.
    ///   - day: The day on which it takes place.
    ///   - badge: The badge, or nothing for the usual case.
    init(
        _ name: LocalizedStringKey,
        on day: LocalizedStringKey,
        @ViewBuilder badge: () -> Badge = { EmptyView() }
    ) {
        self.name = name
        self.day = day
        self.badge = badge()
    }

    /// The name with its badge, and the day below it.
    var body: some View {
        VStack(alignment: .leading, spacing: DbfTokens.Sizes.space1) {
            NameWithBadge {
                Text(name).dbfTextStyle(.label)
            } badge: {
                badge
            }
            Text(day).dbfTextStyle(.small).foregroundStyle(.dbf(.textMuted))
        }
    }
}
