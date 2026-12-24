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

    /// The time before each look at the page: right after the occasion, and once the system has moved the
    /// page by itself.
    private static let pauses = [Duration.milliseconds(20), .milliseconds(400)]

    /// Tells that the keyboard has opened, or that people have moved to another field meanwhile.
    private static let openings = NotificationCenter.default
        .publisher(for: UIResponder.keyboardDidShowNotification)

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
            .onReceive(Self.openings) { _ in
                if isWriting { openings += 1 }
            }
            .task(id: occasion) { await comeAboveKeyboard() }
    }

    /// The last occasion, or nothing if people write elsewhere.
    private var occasion: Occasion? {
        isWriting ? Occasion(openings: openings, text: text) : nil
    }

    /// Lets the page show the field, as long as people write in it.
    private func comeAboveKeyboard() async {
        guard isWriting else { return }
        for pause in Self.pauses {
            guard (try? await Task.sleep(for: pause)) != nil else { return }
            place.comeAboveKeyboard(isAnimated: !isMotionReduced)
        }
    }
}
