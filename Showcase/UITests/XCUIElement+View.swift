import XCTest

/// What people see of the app without scrolling.
extension XCUIElement {
    /// How long a test watches whether something changes although it should not.
    private static let watch: TimeInterval = 3

    /// The width of the focus ring around a field.
    private static let ringWidth: CGFloat = 6

    /// Whether people see the whole element, not only a part of it.
    var isInView: Bool { isInView(withRoomOf: 0) }

    /// Whether people see the whole field and the focus ring around it.
    private var isInViewWithItsRing: Bool { isInView(withRoomOf: Self.ringWidth) }

    /// Whether people see the lower end of a field that may be higher than the screen.
    private var isEndInView: Bool {
        exists && frame.maxY <= XCUIApplication().room.maxY
    }

    /// Whether people see at least a part of the element.
    ///
    /// XCTest does not know whether a finger would hit an element far away from the screen, and stops the
    /// test that asks for it.
    var isPartlyInView: Bool {
        XCUIApplication().room.intersects(frame)
    }

    /// Whether people see no part of the element.
    private var isOutOfView: Bool { !isPartlyInView }

    /// Whether the element is wider than high, like an app on a phone that lies on its side.
    var isOnItsSide: Bool { frame.width > frame.height }

    /// Waits until people see the whole element.
    ///
    /// - Returns: Whether they do.
    func comesIntoView() -> Bool {
        wait(for: \.isInView, toEqual: true, timeout: .patience)
    }

    /// Waits until people see the whole field and the focus ring around it.
    ///
    /// - Returns: Whether they do.
    func comesIntoViewWithItsRing() -> Bool {
        wait(for: \.isInViewWithItsRing, toEqual: true, timeout: .patience)
    }

    /// Waits until people see the lower end of a field that may be higher than the screen.
    ///
    /// - Returns: Whether they do.
    func endComesIntoView() -> Bool {
        wait(for: \.isEndInView, toEqual: true, timeout: .patience)
    }

    /// Watches whether people go on seeing the whole element.
    ///
    /// - Returns: Whether they do.
    func staysInView() -> Bool { keeps(\.isInView) }

    /// Waits until the element is on the page, and watches whether the page moves to it then.
    ///
    /// - Returns: Whether it appears where people do not see it.
    func staysOutOfView() -> Bool {
        waitForExistence(timeout: .patience) && keeps(\.isOutOfView)
    }

    /// Watches whether something about the element stays as it is.
    ///
    /// It takes every look to its end. A `wait(for:toEqual:timeout:)` breaks off its last one when the time
    /// is over, and the element then seems to be gone.
    ///
    /// - Parameter state: What stays true.
    /// - Returns: Whether it does.
    private func keeps(_ state: KeyPath<XCUIElement, Bool>) -> Bool {
        let end = Date.now.addingTimeInterval(Self.watch)
        repeat {
            guard self[keyPath: state] else { return false }
        } while Date.now < end
        return true
    }

    /// Tells whether people see the whole element and what surrounds it.
    ///
    /// - Parameter margin: How much people see above and below the element.
    /// - Returns: Whether they see all of it.
    private func isInView(withRoomOf margin: CGFloat) -> Bool {
        exists && XCUIApplication().room.contains(frame.insetBy(dx: 0, dy: -margin)) && isHittable
    }
}

/// The room that the app has for its pages.
extension XCUIApplication {
    /// What covers the lower end of a page while people write: the keys, the words that the system proposes
    /// above them, and the button that closes the keyboard of a text area.
    private var covers: [XCUIElement] {
        [
            keyboards.firstMatch,
            descendants(matching: .any)["SystemInputAssistantView"].firstMatch,
            keyboardCloser,
        ]
    }

    /// The part of the screen that the keyboard leaves free.
    ///
    /// Elements behind the keyboard are hittable on iOS 18, although a finger only hits the keyboard.
    var room: CGRect {
        guard keyboards.firstMatch.exists else { return frame }
        let edge = covers.filter(\.exists).map(\.frame.minY).min() ?? frame.maxY
        return frame.divided(atDistance: edge - frame.minY, from: .minYEdge).slice
    }
}
