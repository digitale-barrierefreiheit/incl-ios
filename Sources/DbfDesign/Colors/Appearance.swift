import SwiftUI
import UIKit

/// How people look at the colors of an app.
package struct Appearance: CaseIterable, Hashable, Sendable {
    /// Light and dark mode, with and without more contrast.
    package static let allCases = [false, true].flatMap { hasMoreContrast in
        [false, true].map { Appearance(isDark: $0, hasMoreContrast: hasMoreContrast) }
    }

    /// Whether light letters stand on a dark background.
    package let isDark: Bool

    /// Whether people have asked for more contrast.
    package let hasMoreContrast: Bool

    /// Describes an appearance.
    ///
    /// - Parameters:
    ///   - isDark: Whether light letters stand on a dark background.
    ///   - hasMoreContrast: Whether people have asked for more contrast.
    package init(isDark: Bool = false, hasMoreContrast: Bool = false) {
        self.isDark = isDark
        self.hasMoreContrast = hasMoreContrast
    }

    /// Reads the appearance from what a view of UIKit knows about its surroundings.
    ///
    /// - Parameter traits: The surroundings.
    package init(_ traits: UITraitCollection) {
        self.init(
            isDark: traits.userInterfaceStyle == .dark,
            hasMoreContrast: traits.accessibilityContrast == .high
        )
    }
}

/// What a view knows about its appearance.
extension EnvironmentValues {
    /// How people look at the colors around a view.
    package var appearance: Appearance {
        Appearance(isDark: colorScheme == .dark, hasMoreContrast: colorSchemeContrast == .increased)
    }
}
