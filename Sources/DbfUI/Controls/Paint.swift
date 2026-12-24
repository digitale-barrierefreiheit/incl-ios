import SwiftUI

/// A color of the design system, and how much of it covers what is below.
struct Paint: ShapeStyle, Equatable {
    /// No color at all.
    static let clear = Paint(.background, opacity: 0)

    /// The purpose of the color.
    let role: DbfColorRole

    /// How much the color covers, from 0 to 1.
    let opacity: Double

    /// Mixes a paint.
    ///
    /// - Parameters:
    ///   - role: The purpose of the color.
    ///   - opacity: How much the color covers, from 0 to 1.
    init(_ role: DbfColorRole, opacity: Double = 1) {
        self.role = role
        self.opacity = opacity
    }

    /// Finds the color for the mode and the contrast of the device and for the surface below a view.
    ///
    /// - Parameter environment: What the view knows about its surroundings.
    /// - Returns: The color.
    func resolve(in environment: EnvironmentValues) -> Color {
        role.resolve(in: environment).opacity(opacity)
    }
}
