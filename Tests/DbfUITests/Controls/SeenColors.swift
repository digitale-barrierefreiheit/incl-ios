import SwiftUI

@testable import DbfUI

/// The colors of a control as people see them on a surface.
struct SeenColors {
    /// The color of the words.
    let words: Color

    /// The color behind the words.
    let ground: Color

    /// The color of the frame.
    let frame: Color

    /// The color of the second line inside the frame.
    let innerLine: Color

    /// The color of the surface around the control.
    let surroundings: Color

    /// Lays the colors of a control over those of a surface.
    ///
    /// - Parameters:
    ///   - palette: The colors of the control.
    ///   - surface: The surface on which the control stands, and the mode.
    init(of palette: Palette, on surface: Ground) {
        surroundings = surface.color(of: .background)
        let below = Self.lay(palette.ground, over: surroundings, on: surface)
        ground = Self.lay(palette.fill, over: below, on: surface)
        frame = Self.lay(palette.frame, over: ground, on: surface)
        innerLine = Self.lay(palette.innerLine, over: ground, on: surface)
        words = surface.color(of: palette.words)
    }

    /// Mixes a paint with the color below it.
    ///
    /// - Parameters:
    ///   - paint: The paint.
    ///   - below: The color below it.
    ///   - surface: The surface on which the control stands, and the mode.
    /// - Returns: The color that people see.
    private static func lay(_ paint: Paint, over below: Color, on surface: Ground) -> Color {
        let upper = surface.color(of: paint.role).resolve(in: EnvironmentValues())
        let lower = below.resolve(in: EnvironmentValues())
        let share = paint.opacity * Double(upper.opacity)
        return Color(
            red: mix(upper.red, with: lower.red, share: share),
            green: mix(upper.green, with: lower.green, share: share),
            blue: mix(upper.blue, with: lower.blue, share: share)
        )
    }

    /// Mixes the amounts of light that two colors have in one of their parts.
    ///
    /// - Parameters:
    ///   - upper: The amount of the upper color.
    ///   - lower: The amount of the color below it.
    ///   - share: How much of the upper color people see.
    /// - Returns: The amount that people see.
    private static func mix(_ upper: Float, with lower: Float, share: Double) -> Double {
        Double(upper) * share + Double(lower) * (1 - share)
    }
}
