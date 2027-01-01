import DbfUI
import SwiftUI
import Testing
import UIKit

/// An app with several areas that a test has opened in the window of a small phone.
@MainActor
struct OpenApp {
    /// The window, whose bar exists only as long as somebody keeps it.
    private let window = UIWindow(frame: CGRect(x: 0, y: 0, width: 320, height: 640))

    /// Opens an app.
    ///
    /// - Parameters:
    ///   - navigation: The areas of the app.
    ///   - windowWidth: What the app believes about its window, such as on an iPad.
    init(_ navigation: some View, in windowWidth: UserInterfaceSizeClass = .compact) {
        let areas = navigation.environment(\.horizontalSizeClass, windowWidth)
        window.rootViewController = UIHostingController(rootView: areas)
        window.isHidden = false
        window.layoutIfNeeded()
    }

    /// The areas in the tab bar of the system, which in a wide window on an iPad exists without being on the
    /// screen.
    ///
    /// - Returns: The tab bar.
    /// - Throws: An error if there is none.
    func tabBar() throws -> UITabBar {
        try #require(Self.tabBar(below: window.rootViewController))
    }

    /// Finds the tab bar of the system.
    ///
    /// - Parameter controller: What holds the areas somewhere below it.
    /// - Returns: The tab bar, or nothing if there is none.
    private static func tabBar(below controller: UIViewController?) -> UITabBar? {
        guard let controller else { return nil }
        return (controller as? UITabBarController)?.tabBar
            ?? controller.children.compactMap { tabBar(below: $0) }.first
    }
}
