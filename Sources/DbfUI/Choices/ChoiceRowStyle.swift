import SwiftUI

/// Draws the row of a list from which people choose.
struct ChoiceRowStyle: ButtonStyle {
    /// Draws the row.
    ///
    /// - Parameter configuration: The words of the row, and whether somebody presses it.
    /// - Returns: The row.
    func makeBody(configuration: Configuration) -> some View {
        ChoiceRowFace(configuration: configuration)
    }
}

/// What people see of a row, in each of its states.
private struct ChoiceRowFace: View {
    /// The words of the row, and whether somebody presses it.
    let configuration: ButtonStyleConfiguration

    /// Whether people can choose the possibility.
    @Environment(\.isEnabled) private var isEnabled

    /// Whether a pointer rests on the row.
    @State private var isUnderPointer = false

    /// The room above and below the words.
    @ScaledMetric(relativeTo: .body) private var verticalMargin = DbfTokens.Sizes.space2

    /// The row, which is high enough for every finger.
    var body: some View {
        configuration.label
            .multilineTextAlignment(.leading)
            .foregroundStyle(.dbf(isEnabled ? .text : .textMuted))
            .padding(.vertical, verticalMargin)
            .frame(minHeight: DbfTokens.Sizes.targetIos)
            .background(isTouched ? Paint(.text, opacity: DbfTokens.Tint.hover) : .clear, in: Rectangle())
            .contentShape(Rectangle())
            .onHover { isUnderPointer = $0 }
            .animation(.colorChange, value: isTouched)
    }

    /// Whether a finger or a pointer is on a row that people can choose.
    private var isTouched: Bool {
        isEnabled && (isUnderPointer || configuration.isPressed)
    }
}
