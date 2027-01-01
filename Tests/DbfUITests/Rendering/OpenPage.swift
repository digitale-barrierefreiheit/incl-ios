import SwiftUI
import Testing
import UIKit

@testable import DbfUI

/// A page that a test has opened in a window, by default in that of a small phone.
///
/// A test keeps it in a variable, not in a property of its suite. If a test waits for nothing, Swift Testing
/// releases these properties on another thread, and UIKit crashes when one of them holds a window or a view.
@MainActor
struct OpenPage {
    /// The time after which the page stands still.
    private static let rest = Duration.seconds(1)

    /// The window.
    private let window: UIWindow

    /// What holds the page.
    private let controller: UIViewController

    /// Opens a page.
    ///
    /// - Parameters:
    ///   - page: The page.
    ///   - size: The size of the window.
    ///   - keyboardHeight: How much of its lower end a keyboard covers.
    ///   - widthBesideCamera: How much of both sides stays free, as on a phone that lies on its side.
    init(
        _ page: some View,
        in size: CGSize = CGSize(width: 320, height: 640),
        keyboardHeight: CGFloat = 0,
        widthBesideCamera: CGFloat = 0
    ) {
        window = UIWindow(frame: CGRect(origin: .zero, size: size))
        controller = UIHostingController(rootView: page)
        controller.additionalSafeAreaInsets.bottom = keyboardHeight
        controller.additionalSafeAreaInsets.left = widthBesideCamera
        controller.additionalSafeAreaInsets.right = widthBesideCamera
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

    /// Covers the lower end of the page with a keyboard and tells the app about it, as the system does.
    ///
    /// - Parameter height: How much of the page the keyboard covers.
    func openKeyboard(height: CGFloat) {
        controller.additionalSafeAreaInsets.bottom = height
        NotificationCenter.default.post(name: UIResponder.keyboardDidShowNotification, object: nil)
    }

    /// Opens something above the page, as the system does with a question.
    func openQuestion() {
        controller.present(UIViewController(), animated: false)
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

    /// Everything that UIKit has in the window, from the outside to the inside.
    var views: [UIView] {
        var found: [UIView] = [window]
        var next = 0
        while next < found.count {
            found += found[next].subviews
            next += 1
        }
        return found
    }

    /// The text view of the system in which people write, if the page has one.
    var textView: UITextView? {
        views.lazy.compactMap { $0 as? UITextView }.first
    }

    /// The field of the system in which people search, if the page has one.
    var searchField: UISearchTextField? {
        views.lazy.compactMap { $0 as? UISearchTextField }.first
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
