import SwiftUI

/// Every role colors texts, shapes and surfaces.
extension DbfColorRole: ShapeStyle {
    /// Finds the color for the mode of the device and the surface below a view.
    ///
    /// - Parameter environment: What the view knows about its surroundings.
    /// - Returns: The color.
    public func resolve(in environment: EnvironmentValues) -> Color {
        color(on: environment.dbfSurface, in: environment.colorScheme)
    }

    /// The color of the role.
    ///
    /// - Parameters:
    ///   - surface: The surface on which the color is drawn.
    ///   - colorScheme: Light or dark mode.
    /// - Returns: The color.
    package func color(on surface: DbfSurface, in colorScheme: ColorScheme) -> Color {
        let role = surface.replacement(for: self)
        return (colorScheme == .dark ? role.dark : role.light).opacity(surface.opacity(of: self))
    }
}

/// Short names for roles, such as `.foregroundStyle(.dbf(.textMuted))`.
extension ShapeStyle where Self == DbfColorRole {
    /// A color of the design system, named after what it is for.
    ///
    /// - Parameter role: The purpose of the color.
    /// - Returns: A style that takes the right color for the mode and the surface.
    public static func dbf(_ role: DbfColorRole) -> DbfColorRole {
        role
    }
}
