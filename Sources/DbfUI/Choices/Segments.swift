import SwiftUI

/// The segments of a segmented button: side by side, or one below the other where their words have too little
/// room.
struct Segments<Value: Hashable>: View {
    /// The possibilities.
    let choices: [Choice<Value>]

    /// What people have chosen, if anything.
    let chosen: Value?

    /// The question that the segments answer.
    let question: Question

    /// Why nobody can choose now.
    var reason: LocalizedStringKey?

    /// Whether the chosen segment shows no check mark.
    let isCheckMarkHidden: Bool

    /// Whether every segment is as wide as the widest.
    let isEqualWidth: Bool

    /// Chooses a possibility.
    let choose: (Value) -> Void

    /// Symbols without words stay in one row, everything else moves where it fits.
    var body: some View {
        if choices.allSatisfy(\.isLabelHidden) {
            row
        } else {
            ViewThatFits(in: .horizontal) {
                row
                column
            }
        }
    }

    /// The segments side by side.
    private var row: some View {
        SegmentRow(isEqualWidth: isEqualWidth) { segments(in: .row) }
    }

    /// The segments one below the other.
    private var column: some View {
        VStack(spacing: -ChoicePlace.divider) { segments(in: .column) }
    }

    /// Every possibility as a segment.
    ///
    /// - Parameter arrangement: How the segments stand beside each other.
    /// - Returns: The segments in their order.
    private func segments(in arrangement: ChoicePlace.Arrangement) -> some View {
        ForEach(choices, id: \.value) { choice in
            Segment(
                choice: choice,
                isChosen: choice.value == chosen,
                isCheckMarkHidden: isCheckMarkHidden,
                place: ChoicePlace(
                    arrangement: arrangement,
                    isFirst: choice.value == choices.first?.value,
                    isLast: choice.value == choices.last?.value
                ),
                spokenLabel: question.spoken(Text(choice.label)),
                hint: choice.hint ?? reason
            ) {
                choose(choice.value)
            }
        }
    }
}
