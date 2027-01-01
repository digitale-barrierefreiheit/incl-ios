import DbfUI
import SwiftUI

/// What stands in a popover, below its title and a button that closes it.
///
/// Not everybody can swipe a sheet away or hit the page beside a popover.
struct PopoverContent<Content: View>: View {
    /// What the popover is about.
    let title: LocalizedStringKey

    /// The parts below each other.
    @ViewBuilder let content: Content

    /// Closes the popover.
    @Environment(\.dismiss) private var dismiss

    /// The parts on the surface of a popover, which lets nothing shine through.
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: DbfTokens.Sizes.space6) { content }
                    .dbfTextStyle(.body)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(DbfTokens.Sizes.layoutGutterNarrow)
            }
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Fertig") { dismiss() }
                }
            }
        }
        .dbfPresentation()
    }
}
