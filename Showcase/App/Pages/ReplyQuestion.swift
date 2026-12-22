import DbfUI
import SwiftUI

/// A question with two short answers, after somebody has sent the form without choosing one.
struct ReplyQuestion: View {
    /// The ways to answer somebody.
    private enum Reply {
        /// In writing.
        case email

        /// By talking.
        case phone
    }

    /// The way that this person has chosen, if any.
    @State private var reply: Reply?

    /// The question and its answers.
    var body: some View {
        DbfRadioGroup(
            "Wie sollen wir dir antworten?",
            selection: $reply,
            options: [.init(.email, "E-Mail", icon: .mail), .init(.phone, "Telefon", icon: .phone)],
            error: reply == nil ? "Wähle aus, wie wir dir antworten sollen." : nil,
            style: .segmentedButton()
        )
    }
}
