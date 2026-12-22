import SwiftUI
import Testing

@testable import DbfUI

/// Large text on a phone needs the room of the margins.
struct LineRoomTests {
    /// A line has little room only if the text is large and the window is narrow.
    ///
    /// - Parameters:
    ///   - textSize: The text size that people have chosen.
    ///   - windowWidth: Whether the window is narrow or wide.
    ///   - room: The room that a line leaves for words.
    @Test(arguments: [
        (DynamicTypeSize.large, UserInterfaceSizeClass.compact, LineRoom.ample),
        (.xxxLarge, .compact, .ample),
        (.accessibility1, .compact, .scarce),
        (.accessibility2, .compact, .scarce),
        (.accessibility3, .compact, .minimal),
        (.accessibility5, .compact, .minimal),
        (.accessibility5, .regular, .ample),
    ])
    func dependsOnTextAndWindow(
        textSize: DynamicTypeSize,
        windowWidth: UserInterfaceSizeClass,
        room: LineRoom
    ) {
        var environment = EnvironmentValues()
        environment.dynamicTypeSize = textSize
        environment.horizontalSizeClass = windowWidth
        #expect(environment.lineRoom == room)
        #expect(environment.isRoomScarce == (room != .ample))
    }
}
