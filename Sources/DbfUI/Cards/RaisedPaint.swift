import SwiftUI

/// The color of a surface that lies above the page and casts a crisp shadow, without any blur.
///
/// The light comes from the top left in every language, as in the logo, so the shadow lies at the bottom
/// right.
struct RaisedPaint: ShapeStyle {
    /// The color of the surface.
    let surface: DbfColorRole

    /// The color of the shadow.
    let shadow: DbfColorRole

    /// How far the shadow reaches out below the surface.
    let depth: CGFloat

    /// Finds the colors for the mode and the contrast of the device and for the surface below a view.
    ///
    /// - Parameter environment: What the view knows about its surroundings.
    /// - Returns: The color with its shadow.
    func resolve(in environment: EnvironmentValues) -> some ShapeStyle {
        surface.resolve(in: environment)
            .shadow(.drop(color: shadow.resolve(in: environment), radius: 0, x: depth, y: depth))
    }
}
