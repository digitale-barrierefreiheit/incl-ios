import SwiftUI

/// How much room a device leaves for words.
extension EnvironmentValues {
    /// How much room a line leaves for words, with the text size that people have chosen and in the window of
    /// the app.
    var lineRoom: LineRoom {
        LineRoom(textSize: dynamicTypeSize, windowWidth: horizontalSizeClass)
    }

    /// Whether long words need the room of margins and symbols to stay whole.
    var isRoomScarce: Bool {
        lineRoom != .ample
    }
}
