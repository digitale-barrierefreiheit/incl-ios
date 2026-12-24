import DbfUI
import SwiftUI

/// A form whose answer appears below the button that sends it.
///
/// The application arrives at the third attempt, so that people see what happens before.
struct ApplicationForm: View {
    /// What has become of an application.
    private enum Answer {
        /// The connection has broken.
        case failed

        /// The association has the application.
        case arrived
    }

    /// The attempt at which the application arrives.
    private static let lastAttempt = 3

    /// The name of this person.
    @State private var name = "Samira Yilmaz"

    /// How often this person has sent the application.
    @State private var attempts = 0

    /// Whether the application is on its way.
    @State private var isSending = false

    /// What people know about the application.
    @State private var answer: Answer?

    /// Whether VoiceOver reads the button that sends the form.
    @AccessibilityFocusState private var isSendButtonFocused: Bool

    /// Whether the form has the whole screen for itself.
    @Environment(\.isExampleAlone) private var isExampleAlone

    /// The form with its answer.
    ///
    /// In its picture, the first attempt has already failed.
    var body: some View {
        DbfForm {
            DbfTextField("Name", text: $name).onSubmit(send)
            DbfButton("Antrag absenden", isLoading: isSending && answer == nil, action: send)
                .accessibilityFocused($isSendButtonFocused)
            switch answer {
            case .failed: failure
            case .arrived: success
            case nil: if isSending { Text("Der Antrag wird gesendet.") }
            }
        }
        .onAppear { if isExampleAlone { (attempts, answer) = (1, .failed) } }
    }

    /// What people read after a failed attempt, with a button for the next one.
    private var failure: some View {
        DbfNotice(
            .error,
            title: attempts == 1
                ? "Der Antrag wurde nicht gesendet."
                : "Der Antrag wurde wieder nicht gesendet (Versuch\u{A0}\(attempts)).",
            announcement: .assertive
        ) {
            Text("Die Verbindung ist abgebrochen. Deine Eingaben bleiben erhalten.")
        } actions: {
            DbfButton("Noch einmal senden", variant: .secondary, isLoading: isSending, action: sendAgain)
        }
    }

    /// What people read when the application has arrived.
    private var success: some View {
        DbfNotice(.success, title: "Dein Antrag ist angekommen.", announcement: .polite) {
            Text("Der Vorstand entscheidet darüber.")
        }
    }

    /// Sends the application, and takes away what people have read before.
    private func send() {
        if answer == .arrived { attempts = 0 }
        answer = nil
        sendAgain()
    }

    /// Sends the application while the notice stays, because the button for it stands in the notice.
    private func sendAgain() {
        isSending = true
        Task {
            guard await Connection.hasAnswered() else { return }
            isSending = false
            attempts += 1
            if attempts < Self.lastAttempt { answer = .failed } else { finish() }
        }
    }

    /// Tells that the application has arrived.
    ///
    /// VoiceOver first goes back to the button of the form, because the one in the notice disappears.
    private func finish() {
        isSendButtonFocused = true
        answer = .arrived
    }
}
