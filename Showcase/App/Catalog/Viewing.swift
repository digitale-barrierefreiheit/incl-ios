import SwiftUI

/// How people look at the components, as if they had changed the settings of their device.
struct Viewing: ViewModifier {
    /// Whether the app is dark.
    var isDark = false

    /// Whether letters are much larger than usual.
    var isTextLarge = false

    /// Whether lines run from right to left, as in Arabic and Hebrew.
    var isRightToLeft = false

    /// Applies the settings.
    ///
    /// - Parameter content: The app.
    /// - Returns: The app as people want to look at it.
    func body(content: Content) -> some View {
        content
            .preferredColorScheme(isDark ? .dark : nil)
            .transformEnvironment(\.dynamicTypeSize) { textSize in
                if isTextLarge { textSize = .accessibility3 }
            }
            .transformEnvironment(\.layoutDirection) { direction in
                if isRightToLeft { direction = .rightToLeft }
            }
    }
}
