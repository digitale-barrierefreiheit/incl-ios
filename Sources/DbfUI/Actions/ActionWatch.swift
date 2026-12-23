import Combine
import SwiftUI
import UIKit

/// Forgets the last action as soon as people scroll or write while they wait for its answer.
///
/// The view itself shows nothing.
struct ActionWatch: View {
    /// What the system tells when people go into a field, and with each letter that they write.
    private static let writing = Publishers.MergeMany(
        [
            UITextField.textDidBeginEditingNotification, UITextField.textDidChangeNotification,
            UITextView.textDidBeginEditingNotification, UITextView.textDidChangeNotification,
        ].map { NotificationCenter.default.publisher(for: $0) }
    )

    /// Hears fingers in the window, and what the system tells about its fields.
    var body: some View {
        ScrollListener { LastAction.shared.forget() }
            .onReceive(Self.writing.receive(on: DispatchQueue.main)) { goOn(in: $0.object as? UIView) }
            .accessibilityHidden(true)
    }

    /// Forgets the action if people are in a field.
    ///
    /// A field that closes when people send a form may also change its text, because the system corrects the
    /// last word. By now, nobody is in it any more.
    ///
    /// - Parameter field: The field.
    private func goOn(in field: UIView?) {
        if field?.isFirstResponder == true { LastAction.shared.forget() }
    }
}
