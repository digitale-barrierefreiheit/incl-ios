import DbfDesign
import SwiftUI

/// The contrast between two colors as WCAG 2.2 defines it, from 1 for equal colors to 21 for black on white.
package struct Contrast {
    /// How many times lighter the lighter color is.
    package let ratio: Double

    /// Compares two colors.
    ///
    /// - Parameters:
    ///   - foreground: The color of a text or a line.
    ///   - background: The color behind it.
    package init(of foreground: Color, on background: Color) {
        let luminances = [foreground, background].map(Self.luminance).sorted(by: >)
        ratio = (luminances[0] + 0.05) / (luminances[1] + 0.05)
    }

    /// Compares two roles as they show on a surface.
    ///
    /// - Parameters:
    ///   - foreground: The role of a text or a line.
    ///   - background: The role behind it.
    ///   - surface: The surface on which both are drawn.
    ///   - appearance: Light or dark mode, with or without more contrast.
    package init(
        of foreground: DbfColorRole,
        on background: DbfColorRole,
        surface: DbfSurface = .page,
        in appearance: Appearance
    ) {
        self.init(
            of: foreground.color(on: surface, in: appearance),
            on: background.color(on: surface, in: appearance)
        )
    }

    /// How much light a color gives off.
    ///
    /// - Parameter color: The color.
    /// - Returns: A number from 0 for black to 1 for white.
    private static func luminance(of color: Color) -> Double {
        let light = color.resolve(in: EnvironmentValues())
        let shares = [(0.2126, light.linearRed), (0.7152, light.linearGreen), (0.0722, light.linearBlue)]
        return shares.map { share, light in share * Double(light) }.reduce(0, +)
    }
}
