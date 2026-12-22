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

    /// The color of the surface around the control.
    let surroundings: Color

    /// Lays the colors of a control over those of a surface.
    ///
    /// - Parameters:
    ///   - palette: The colors of the control.
    ///   - surface: The surface on which the control stands, and the mode.
    init(of palette: ControlPalette, on surface: Ground) {
        surroundings = surface.color(of: .background)
        ground = Self.lay(palette.fill, over: surroundings, on: surface)
        frame = Self.lay(palette.frame, over: ground, on: surface)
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
        let parts = [(upper.red, lower.red), (upper.green, lower.green), (upper.blue, lower.blue)]
            .map { Double($0) * share + Double($1) * (1 - share) }
        return Color(red: parts[0], green: parts[1], blue: parts[2])
    }
}
