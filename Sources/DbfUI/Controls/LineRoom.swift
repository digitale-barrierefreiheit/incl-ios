import SwiftUI

/// How much room a line leaves for words.
enum LineRoom: CaseIterable {
    /// Enough for several words.
    case ample

    /// Enough for a few letters more than a long word: large text on a narrow screen, such as a phone.
    ///
    /// Controls then give up a part of their margins and their symbols, so that long words stay whole.
    case scarce

    /// Hardly enough for a single word: very large text on a narrow screen.
    ///
    /// Controls then leave the line to their words as far as they can.
    case minimal
}

/// The room that a line has on this device.
extension LineRoom {
    /// Finds out how much room a line leaves for words.
    ///
    /// - Parameters:
    ///   - textSize: The text size that people have chosen.
    ///   - windowWidth: Whether the window is narrow or wide.
    init(textSize: DynamicTypeSize, windowWidth: UserInterfaceSizeClass?) {
        self =
            if windowWidth == .regular || !textSize.isAccessibilitySize {
                .ample
            } else if textSize < .accessibility3 {
                .scarce
            } else {
                .minimal
            }
    }
}
