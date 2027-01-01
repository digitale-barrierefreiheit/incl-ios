import SwiftUI

/// The words of a toggle button or a segment, and before them the room of the check mark.
struct WordsBehindCheckMark<Label: View>: View {
    /// How the check mark and the words stand beside each other now.
    let composition: ChoiceComposition

    /// The words.
    @ViewBuilder let label: Label

    /// How large the person reads.
    @TextScale private var textScale: CGFloat

    /// Both of them side by side.
    var body: some View {
        HStack(spacing: composition.gap * textScale) {
            if composition.hasRoomForCheckMark { checkMark }
            label
        }
    }

    /// The check mark in its room, which stays empty while the control is off.
    private var checkMark: some View {
        CheckMark(square: composition.checkMarkSquare)
            .frame(width: checkMarkRoom, height: checkMarkRoom)
            .opacity(composition.isOn ? 1 : 0)
    }

    /// The width and the height of the room in which the check mark stands.
    private var checkMarkRoom: CGFloat {
        composition.checkMarkRoom * textScale
    }
}
