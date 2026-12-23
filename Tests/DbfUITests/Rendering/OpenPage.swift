import SwiftUI
import Testing
import UIKit

@testable import DbfUI

/// A page that a test has opened in the window of a small phone.
///
/// A test keeps it in a variable, not in a property of its suite. If a test waits for nothing, Swift Testing
/// releases these properties on another thread, and UIKit crashes when one of them holds a window or a view.
@MainActor
struct OpenPage {
    /// The time after which the page stands still.
    private static let rest = Duration.seconds(1)

    /// The window.
    private let window = UIWindow(frame: CGRect(x: 0, y: 0, width: 320, height: 640))

    /// What holds the page.
    private let controller: UIViewController

    /// Opens a page.
    ///
    /// - Parameters:
    ///   - page: The page.
    ///   - keyboardHeight: How much of its lower end a keyboard covers.
    init(_ page: some View, keyboardHeight: CGFloat = 0) {
        controller = UIHostingController(rootView: page)
        controller.additionalSafeAreaInsets.bottom = keyboardHeight
        window.rootViewController = controller
        window.isHidden = false
    }

    /// Waits until a part is on the page, for which a busy machine takes its time, and the page stands still.
    ///
    /// - Parameter place: The place of the part.
    /// - Throws: An error if the test ends too early, or if the part does not appear.
    func waitUntilItRests(with place: Place) async throws {
        try #require(await place.isOnPage())
        try await Task.sleep(for: Self.rest)
    }

    /// Finds a part in the window.
    ///
    /// - Parameter place: The place of the part.
    /// - Returns: Where it stands.
    /// - Throws: An error if it is not on the page.
    func frame(of place: Place) throws -> CGRect {
        let mark = try #require(place.mark)
        return mark.convert(mark.bounds, to: window)
    }

    /// The text view of the system in which people write, if the page has one.
    var textView: UITextView? {
        var views: [UIView] = [window]
        while let view = views.popLast() {
            if view is UITextView { return view as? UITextView }
            views += view.subviews
        }
        return nil
    }

    /// Tells whether people see the whole of a part, as exactly as a point.
    ///
    /// - Parameter place: The place of the part.
    /// - Returns: Whether it stands between the bars and the keyboard.
    /// - Throws: An error if it is not on the page.
    func shows(_ place: Place) throws -> Bool {
        let room = window.bounds.inset(by: controller.view.safeAreaInsets)
        return try room.insetBy(dx: -1, dy: -1).contains(frame(of: place))
    }
}
