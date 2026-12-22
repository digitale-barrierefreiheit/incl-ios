import DbfTestSupport
import SwiftUI
import Testing

@testable import DbfDesign

/// Colors are the ones of the design system, and texts are easy to read in them.
struct ColorTests {
    /// The light that a color gives off, by which two colors can be compared however they were made.
    ///
    /// - Parameter color: The color.
    /// - Returns: Red, green, blue and opacity.
    private func light(of color: Color) -> Color.Resolved {
        color.resolve(in: EnvironmentValues())
    }

    /// The digits of the design system give red, green and blue.
    @Test func readsHexadecimalDigits() {
        let color = light(of: Color(hex: 0x1D71B8))
        #expect(abs(color.red - 29.0 / 255) < 0.001)
        #expect(abs(color.green - 113.0 / 255) < 0.001)
        #expect(abs(color.blue - 184.0 / 255) < 0.001)
        #expect(color.opacity == 1)
    }

    /// A role has another color in dark mode.
    @Test func followsTheMode() {
        let action = DbfColorRole.action
        #expect(light(of: action.color(on: .page, in: .light)) == light(of: DbfTokens.Colors.blue700))
        #expect(light(of: action.color(on: .page, in: .dark)) == light(of: DbfTokens.Colors.blue300))
    }

    /// A role takes its color from the mode and the surface around a view.
    @Test func followsTheSurroundings() {
        var environment = EnvironmentValues()
        #expect(environment.dbfSurface == .page)
        #expect(light(of: DbfColorRole.link.resolve(in: environment)) == light(of: DbfTokens.LightRoles.link))
        environment.dbfSurface = .emphasis
        environment.colorScheme = .dark
        #expect(
            light(of: DbfColorRole.link.resolve(in: environment))
                == light(of: DbfTokens.DarkRoles.emphasisLink)
        )
    }

    /// Every surface is filled with its own color.
    ///
    /// - Parameters:
    ///   - surface: The surface.
    ///   - expected: The role of its color.
    @Test(arguments: [
        (DbfSurface.page, DbfColorRole.background), (.calm, .surfaceCalm), (.emphasis, .surfaceEmphasis),
    ])
    func fillsSurfaces(surface: DbfSurface, expected: DbfColorRole) {
        #expect(surface.replacement(for: .background) == expected)
    }

    /// Separators only shine through an emphasis surface.
    @Test func softensSeparatorsOnEmphasis() {
        let separator = light(of: DbfColorRole.border.color(on: .emphasis, in: .light))
        #expect(abs(separator.opacity - 0.35) < 0.001)
        #expect(light(of: DbfColorRole.border.color(on: .page, in: .light)).opacity == 1)
    }

    /// Texts reach 7 : 1 on every surface in both modes, more than WCAG asks for on level AA.
    ///
    /// - Parameters:
    ///   - surface: The surface.
    ///   - colorScheme: Light or dark mode.
    @Test(arguments: DbfSurface.allCases, ColorScheme.allCases)
    func makesTextsEasyToRead(surface: DbfSurface, colorScheme: ColorScheme) {
        for role in [DbfColorRole.text, .textMuted, .heading, .link] {
            let contrast = Contrast(of: role, on: .background, surface: surface, colorScheme: colorScheme)
            #expect(contrast.ratio >= 7, "\(role)")
        }
        #expect(Contrast(of: .onAction, on: .action, surface: surface, colorScheme: colorScheme).ratio >= 7)
    }

    /// The frames of controls reach 3 : 1 on every surface in both modes.
    ///
    /// - Parameters:
    ///   - surface: The surface.
    ///   - colorScheme: Light or dark mode.
    @Test(arguments: DbfSurface.allCases, ColorScheme.allCases)
    func makesControlsEasyToSee(surface: DbfSurface, colorScheme: ColorScheme) {
        let contrast = Contrast(
            of: .borderControl,
            on: .background,
            surface: surface,
            colorScheme: colorScheme
        )
        #expect(contrast.ratio >= 3)
    }
}
