import SwiftUI

/// Makes a control that stands alone look like a link in a text, with a row that every finger can hit.
struct LinkStyle: ButtonStyle {
    /// Draws the row.
    ///
    /// - Parameter configuration: The words of the link, and whether somebody presses it.
    /// - Returns: The row.
    func makeBody(configuration: Configuration) -> some View {
        LinkFace(configuration: configuration)
    }
}

/// What people see of a link that stands alone.
private struct LinkFace: View {
    /// The words of the link, and whether somebody presses it.
    let configuration: ButtonStyleConfiguration

    /// Whether a pointer rests on the link.
    @State private var isUnderPointer = false

    /// The words in a row that is a target as a whole.
    var body: some View {
        configuration.label
            .dbfTextStyle(.body)
            .multilineTextAlignment(.leading)
            .foregroundStyle(.dbf(isUnderPointer || configuration.isPressed ? .linkHover : .link))
            .frame(maxWidth: .infinity, minHeight: DbfTokens.Sizes.targetIos, alignment: .leading)
            .takingNeededHeight()
            .contentShape(Rectangle())
            .onHover { isUnderPointer = $0 }
    }
}
