import SwiftUI

/// Keeps the text of a field away from its frame, and makes the field as wide as its column and as high as a
/// finger needs it.
struct FieldMargins: ViewModifier {
    /// The room beside the text.
    @ScaledMetric(relativeTo: .body) private var margin = DbfTokens.Sizes.space3

    /// The room above and below the text.
    @ScaledMetric(relativeTo: .body) private var verticalMargin = DbfTokens.Sizes.space2

    /// Adds the room.
    ///
    /// - Parameter content: The text of the field.
    /// - Returns: The text, with the room up to the frame.
    func body(content: Content) -> some View {
        content
            .dbfTextStyle(.body)
            .padding(.horizontal, margin)
            .padding(.vertical, verticalMargin)
            .frame(
                maxWidth: .infinity,
                minHeight: DbfTokens.Sizes.targetIos - 2 * DbfTokens.Sizes.borderControl,
                alignment: .leading
            )
    }
}
