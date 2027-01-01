import DbfUI
import SwiftUI

/// A name with its badge behind it, or below it where both have no room side by side.
struct NameWithBadge<Name: View, Badge: View>: View {
    /// The name.
    @ViewBuilder let name: Name

    /// The badge, or nothing for the usual case.
    @ViewBuilder let badge: Badge

    /// Both of them, which VoiceOver reads together.
    var body: some View {
        ViewThatFits(in: .horizontal) {
            HStack(alignment: .firstTextBaseline, spacing: 8) {
                name
                badge
            }
            VStack(alignment: .leading, spacing: 4) {
                name
                badge
            }
        }
        .foregroundStyle(.dbf(.text))
        .accessibilityElement(children: .combine)
    }
}
