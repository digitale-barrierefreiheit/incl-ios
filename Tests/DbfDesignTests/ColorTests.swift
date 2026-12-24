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

    /// A role has another color in dark mode, and a stronger one for people who have asked for more contrast.
    ///
    /// - Parameters:
    ///   - appearance: How people look at the colors.
    ///   - expected: The color of buttons.
    @Test(arguments: [
        (Appearance(), DbfTokens.Colors.blue700),
        (Appearance(isDark: true), DbfTokens.Colors.blue300),
        (Appearance(hasMoreContrast: true), DbfTokens.Colors.blue800),
        (Appearance(isDark: true, hasMoreContrast: true), DbfTokens.Colors.blue200),
    ])
    func followsTheAppearance(appearance: Appearance, expected: Color) {
        #expect(light(of: DbfColorRole.action.color(on: .page, in: appearance)) == light(of: expected))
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

    /// Lines and whatever people cannot use have colors of their own on an emphasis surface.
    ///
    /// The pale gray of a page would glare there. On a calm surface, the words of a control that people
    /// cannot use stay gray, while secondary text becomes as strong as running text.
    ///
    /// - Parameters:
    ///   - surface: The surface.
    ///   - role: The role that a view asks for.
    ///   - expected: The role whose color the view gets.
    @Test(arguments: [
        (DbfSurface.emphasis, DbfColorRole.border, DbfColorRole.emphasisBorder),
        (.emphasis, .borderDisabled, .emphasisBorder),
        (.emphasis, .textDisabled, .emphasisTextDisabled),
        (.emphasis, .surfaceDisabled, .surfaceEmphasis),
        (.calm, .textDisabled, .textDisabled),
        (.calm, .textMuted, .text),
    ])
    func staysQuietOnColoredSurfaces(surface: DbfSurface, role: DbfColorRole, expected: DbfColorRole) {
        #expect(surface.replacement(for: role) == expected)
    }

    /// Whatever people cannot use looks different from what they can use, also with more contrast.
    ///
    /// - Parameters:
    ///   - surface: The surface.
    ///   - appearance: Light or dark mode, with or without more contrast.
    @Test(arguments: DbfSurface.allCases, Appearance.allCases)
    func tellsApartWhatPeopleCannotUse(surface: DbfSurface, appearance: Appearance) {
        let frames = Contrast(of: .borderControl, on: .borderDisabled, surface: surface, in: appearance)
        #expect(frames.ratio >= 2.5)
        let words = Contrast(of: .text, on: .textDisabled, surface: surface, in: appearance)
        #expect(words.ratio >= 1.4)
    }

    /// Texts are easy to read on every surface, however people look at the colors.
    ///
    /// - Parameters:
    ///   - surface: The surface.
    ///   - appearance: Light or dark mode, with or without more contrast.
    @Test(arguments: DbfSurface.allCases, Appearance.allCases)
    func makesTextsEasyToRead(surface: DbfSurface, appearance: Appearance) {
        let text = Contrast(of: .text, on: .background, surface: surface, in: appearance)
        #expect(text.ratio >= appearance.leastContrastOfRunningText)
        for role in [DbfColorRole.textMuted, .heading, .link] {
            let contrast = Contrast(of: role, on: .background, surface: surface, in: appearance)
            #expect(contrast.ratio >= appearance.leastContrastOfWords, "\(role)")
        }
        let button = Contrast(of: .onAction, on: .action, surface: surface, in: appearance)
        #expect(button.ratio >= appearance.leastContrastOfWords)
    }

    /// The frames of controls are easy to see on every surface, however people look at the colors.
    ///
    /// - Parameters:
    ///   - surface: The surface.
    ///   - appearance: Light or dark mode, with or without more contrast.
    @Test(arguments: DbfSurface.allCases, Appearance.allCases)
    func makesControlsEasyToSee(surface: DbfSurface, appearance: Appearance) {
        let contrast = Contrast(of: .borderControl, on: .background, surface: surface, in: appearance)
        #expect(contrast.ratio >= appearance.leastContrastOfShapes)
    }

    /// Whoever has asked for more contrast sees even the lines that only separate something.
    ///
    /// - Parameters:
    ///   - surface: The surface.
    ///   - isDark: Whether the mode is dark.
    @Test(arguments: DbfSurface.allCases, [true, false])
    func strengthensSeparators(surface: DbfSurface, isDark: Bool) {
        let appearance = Appearance(isDark: isDark, hasMoreContrast: true)
        let contrast = Contrast(of: .border, on: .background, surface: surface, in: appearance)
        #expect(contrast.ratio >= appearance.leastContrastOfShapes)
    }
}
