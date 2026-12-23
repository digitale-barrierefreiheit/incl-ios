import XCTest

/// What people see of the app without scrolling.
extension XCUIElement {
    /// How long a test watches whether the page moves although it should not.
    private static let watch: TimeInterval = 3

    /// Whether people see the whole element, not only a part of it.
    var isInView: Bool {
        exists && XCUIApplication().room.contains(frame) && isHittable
    }

    /// Whether people see at least a part of the element.
    ///
    /// XCTest does not know whether a finger would hit an element far away from the screen, and stops the
    /// test that asks for it.
    private var isPartlyInView: Bool {
        XCUIApplication().room.intersects(frame)
    }

    /// Waits until people see the whole element.
    ///
    /// - Returns: Whether they do.
    func comesIntoView() -> Bool {
        wait(for: \.isInView, toEqual: true, timeout: .patience)
    }

    /// Waits until the element is on the page, and watches whether the page moves to it then.
    ///
    /// - Returns: Whether it appears where people do not see it.
    func staysOutOfView() -> Bool {
        waitForExistence(timeout: .patience)
            && !wait(for: \.isPartlyInView, toEqual: true, timeout: Self.watch)
    }
}

/// The room that the app has for its pages.
extension XCUIApplication {
    /// The part of the screen that the keyboard leaves free.
    ///
    /// Elements behind the keyboard are hittable on iOS 18, although a finger only hits the keyboard.
    fileprivate var room: CGRect {
        let keyboard = keyboards.firstMatch
        guard keyboard.exists else { return frame }
        return frame.divided(atDistance: keyboard.frame.minY - frame.minY, from: .minYEdge).slice
    }
}
