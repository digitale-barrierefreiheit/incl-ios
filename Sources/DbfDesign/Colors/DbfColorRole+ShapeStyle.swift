import SwiftUI

/// Every role colors texts, shapes and surfaces.
extension DbfColorRole: ShapeStyle {
    /// Finds the color for the mode and the contrast of the device and for the surface below a view.
    ///
    /// - Parameter environment: What the view knows about its surroundings.
    /// - Returns: The color.
    public func resolve(in environment: EnvironmentValues) -> Color {
        color(on: environment.dbfSurface, in: environment.appearance)
    }

    /// The color of the role.
    ///
    /// - Parameters:
    ///   - surface: The surface on which the color is drawn.
    ///   - appearance: How people look at it.
    /// - Returns: The color.
    package func color(on surface: DbfSurface, in appearance: Appearance) -> Color {
        surface.replacement(for: self).color(in: appearance)
            .opacity(surface.opacity(of: self, in: appearance))
    }

    /// The color that the design system gives the role, whatever the surface.
    ///
    /// - Parameter appearance: How people look at it.
    /// - Returns: The color.
    private func color(in appearance: Appearance) -> Color {
        if appearance.hasMoreContrast {
            appearance.isDark ? darkWithMoreContrast : lightWithMoreContrast
        } else {
            appearance.isDark ? dark : light
        }
    }
}

/// Short names for roles, such as `.foregroundStyle(.dbf(.textMuted))`.
extension ShapeStyle where Self == DbfColorRole {
    /// A color of the design system, named after what it is for.
    ///
    /// - Parameter role: The purpose of the color.
    /// - Returns: A style that takes the right color for the mode, the contrast and the surface.
    public static func dbf(_ role: DbfColorRole) -> DbfColorRole {
        role
    }
}
