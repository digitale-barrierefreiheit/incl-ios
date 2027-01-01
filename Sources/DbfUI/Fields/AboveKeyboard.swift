import DbfDesign
import SwiftUI
import UIKit

/// Keeps a field above the keyboard while people write in it, together with its focus ring.
///
/// The system shows only the line in which people begin to write: the keyboard covers the lower edge of the
/// field, and most of a field with several lines. When the text gets longer, the page does not follow it.
struct AboveKeyboard: ViewModifier {
    /// A reason to look whether people see what they write.
    private struct Occasion: Equatable {
        /// How often the keyboard has opened for the field.
        let openings: Int

        /// What people have written.
        let text: String
    }

    /// What people have written.
    let text: String

    /// Whether people write in the field now.
    let isWriting: Bool

    /// How often the keyboard has opened for the field.
    @State private var openings = 0

    /// The place of the field together with its ring.
    @State private var place = Place()

    /// Whether people want as little movement as possible.
    @Environment(\.accessibilityReduceMotion) private var isMotionReduced

    /// Moves the page as soon as people begin to write, and with their text.
    ///
    /// - Parameter content: The field.
    /// - Returns: The field as it is.
    func body(content: Content) -> some View {
        content
            .background { Color.clear.marked(as: place).padding(.vertical, -DbfTokens.Sizes.space2) }
            .onReceive(KeyboardOpening.news) { _ in
                if isWriting { openings += 1 }
            }
            .task(id: occasion) { await comeAboveKeyboard() }
    }

    /// The last occasion, or nothing if people write elsewhere.
    private var occasion: Occasion? {
        isWriting ? Occasion(openings: openings, text: text) : nil
    }

    /// Lets the page show the field, as long as people write in it.
    ///
    /// Whoever has used a button since then waits for its answer. The app may empty the field with it, and
    /// the page would leave the answer again.
    private func comeAboveKeyboard() async {
        guard isWriting else { return }
        for pause in KeyboardOpening.pauses {
            guard (try? await Task.sleep(for: pause)) != nil, LastAction.shared.control == nil
            else { return }
            place.comeAboveKeyboard(isAnimated: !isMotionReduced)
        }
    }
}
