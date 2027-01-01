import SwiftUI

/// The part of a field in which people write.
struct TextInput: View {
    /// What people write.
    @Binding var text: String

    /// What the field asks.
    let question: Question

    /// How many lines are visible at least.
    ///
    /// Without a number, the field holds a single line.
    var rows: Int?

    /// Whether people write in the field now.
    @FocusState.Binding var isFocused: Bool

    /// The text in its frame.
    var body: some View {
        input
            .focused($isFocused)
            .accessibilityQuestion(question)
            .modifier(FieldMargins())
            .background { roomBesideText }
            .modifier(FieldFrame(hasError: question.error != nil))
            .modifier(FocusRing(isVisible: isFocused))
    }

    /// The room between the text and the frame, where a tap also starts to write.
    ///
    /// VoiceOver skips it, because it finds the text itself.
    private var roomBesideText: some View {
        Color.clear
            .contentShape(Rectangle())
            .onTapGesture { isFocused = true }
            .accessibilityHidden(true)
    }

    /// The text field of the system.
    ///
    /// It shows no placeholder, because that would vanish when people start to write. A single line needs no
    /// room to the next one: iOS 18 adds it as long as the field is empty, and the field would get lower with
    /// the first letter.
    @ViewBuilder private var input: some View {
        if let rows {
            TextField(text: $text, prompt: Text(verbatim: ""), axis: .vertical) { Text(question.label) }
                .modifier(PageScrolling())
                .modifier(WritingKeys())
                .modifier(ClosedText())
                .modifier(RoomForRows(rows: rows))
                .modifier(SpokenAvailability(text: text, question: question))
        } else {
            TextField(text: $text, prompt: Text(verbatim: "")) { Text(question.label) }
                .lineSpacing(0)
        }
    }
}
