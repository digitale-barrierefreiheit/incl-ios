import SwiftUI
import UIKit

/// Hands a setting of an app over to its window.
///
/// The contrast and the text size that SwiftUI hands down from view to view do not reach sheets, menus and
/// dialogs, but they all follow the window. The view itself shows nothing.
struct WindowSetting: UIViewRepresentable {
    /// Sets up the window.
    let setUp: @MainActor (UIWindow) -> Void

    /// Creates what finds the window.
    ///
    /// - Parameter context: The surroundings.
    /// - Returns: A view without content.
    func makeUIView(context: Context) -> WindowFinder {
        WindowFinder()
    }

    /// Hands over a new setting.
    ///
    /// - Parameters:
    ///   - finder: The view without content.
    ///   - context: The surroundings.
    func updateUIView(_ finder: WindowFinder, context: Context) {
        finder.setUp = setUp
    }
}
