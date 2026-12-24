import SwiftUI
import UIKit

/// Larger text, which an app can offer in its own settings.
extension View {
    /// Shows a whole app with larger text to people who have asked the app for it.
    ///
    /// The larger size adds to the one that people have set on their device, so that nobody reads smaller
    /// text in the app than elsewhere. Set it on the root view of the app:
    ///
    /// ```swift
    /// WindowGroup {
    ///     NewsView().dbfLargerText(by: settings.textSteps)
    /// }
    /// ```
    ///
    /// iOS has twelve text sizes. Whoever has set the largest one on the device sees it in the app too,
    /// however many steps are added.
    ///
    /// - Parameter steps: How many text sizes larger the text is. With 0, it is as large as on the device.
    /// - Returns: The view.
    public func dbfLargerText(by steps: Int) -> some View {
        background {
            WindowSetting { window in
                guard let textSize = window.textSizeOfDevice?.larger(by: steps) else { return }
                window.traitOverrides.preferredContentSizeCategory = UIContentSizeCategory(textSize)
            }
        }
    }
}

/// What a window knows about the device.
extension UIWindow {
    /// The text size that people have set on the device, also if the window has a larger one.
    fileprivate var textSizeOfDevice: DynamicTypeSize? {
        windowScene.flatMap { DynamicTypeSize($0.traitCollection.preferredContentSizeCategory) }
    }
}
