import DbfTestSupport
import SwiftUI
import Testing

@testable import DbfUI

/// People can read the words of every control in each of its states, and see where the control is.
struct PaletteTests {
    /// The colors of all controls that people can use, whether somebody touches them or not.
    private static let usable = palettes(hasMoreContrast: false)

    /// The colors of controls with a second line inside the frame.
    private static let lined = palettes(hasMoreContrast: true).filter { $0.innerLine != .clear }

    /// The colors of all controls that people cannot use now.
    private static let unavailable: [ControlPalette] =
        DbfButtonVariant.allCases.map(\.unavailablePalette)
        + [false, true].map { ChoiceState(isOn: $0, isEnabled: false).palette }
        + [false, true].map { CheckboxState(isOn: $0, isEnabled: false).palette }
        + [FieldState(isEnabled: false).palette]

    /// The colors of the titles that open something, whether somebody touches them or not.
    private static let titles: [ControlPalette] = [false, true].flatMap { isTouched in
        [DisclosurePlace.text, .accordion]
            .map { $0.palette(isTouched: isTouched) }
            .flatMap { palette in
                [palette.title, palette.sign].map { ControlPalette(words: $0, fill: palette.fill) }
            }
    }

    /// The colors of all fields that people can use.
    private static let fields: [ControlPalette] = [false, true].flatMap { hasError in
        [false, true].map { FieldState(hasError: hasError, isTouched: $0).palette }
    }

    /// The background of a page in all appearances, the only one on which forms stand.
    private static let page = Ground.all.filter { $0.surface == .page }

    /// Collects the colors of all controls that people can use, whether somebody touches them or not.
    ///
    /// - Parameter hasMoreContrast: Whether people have asked for more contrast.
    /// - Returns: The colors of each control in each of its states.
    private static func palettes(hasMoreContrast: Bool) -> [ControlPalette] {
        [false, true].flatMap { isTouched in
            DbfButtonVariant.allCases
                .map { $0.palette(isTouched: isTouched, hasMoreContrast: hasMoreContrast) }
                + [false, true].flatMap { isOn in
                    [
                        ChoiceState(isOn: isOn, isTouched: isTouched, hasMoreContrast: hasMoreContrast)
                            .palette,
                        CheckboxState(isOn: isOn, isTouched: isTouched, hasMoreContrast: hasMoreContrast)
                            .palette,
                    ]
                }
        }
    }

    /// Words reach more than WCAG asks for on level AA.
    ///
    /// - Parameters:
    ///   - palette: The colors of a control that people can use.
    ///   - ground: The surface on which it stands.
    @Test(arguments: usable + titles, Ground.all)
    func makesWordsEasyToRead(palette: ControlPalette, ground: Ground) {
        let colors = SeenColors(of: palette, on: ground)
        let contrast = Contrast(of: colors.words, on: colors.ground)
        #expect(contrast.ratio >= ground.appearance.leastContrastOfWords)
    }

    /// Words of a control that people cannot use still reach 4.5 : 1, although WCAG asks for nothing there.
    ///
    /// - Parameters:
    ///   - palette: The colors of a control that people cannot use.
    ///   - ground: The surface on which it stands.
    @Test(arguments: unavailable, Ground.all)
    func keepsUnavailableWordsReadable(palette: ControlPalette, ground: Ground) {
        let colors = SeenColors(of: palette, on: ground)
        #expect(Contrast(of: colors.words, on: colors.ground).ratio >= 4.5)
    }

    /// A control that people cannot use takes only the quiet colors that are made for it.
    ///
    /// Those of texts and lines get stronger with more contrast, and it would look as if people could use it.
    ///
    /// - Parameter palette: The colors of the control.
    @Test(arguments: unavailable)
    func quietsWhatPeopleCannotUse(palette: ControlPalette) {
        #expect([.textDisabled, .onSelectedDisabled].contains(palette.words))
        #expect([.clear, Paint(.surfaceDisabled), Paint(.selectedDisabled)].contains(palette.fill))
        #expect([.clear, Paint(.borderDisabled), Paint(.selectedDisabled)].contains(palette.frame))
    }

    /// The frame or the fill of a control is easy to see.
    ///
    /// A quiet button shows its words only, like a link.
    ///
    /// - Parameters:
    ///   - palette: The colors of a control that people can use.
    ///   - ground: The surface on which it stands.
    @Test(arguments: usable.filter { $0.frame != .clear || $0.fill != .clear }, Ground.all)
    func makesControlsEasyToFind(palette: ControlPalette, ground: Ground) {
        let colors = SeenColors(of: palette, on: ground)
        let ratios = [colors.ground, colors.frame].map { Contrast(of: $0, on: colors.surroundings).ratio }
        #expect(ratios.contains { $0 >= ground.appearance.leastContrastOfShapes })
    }

    /// A second line stands out from the fill inside it.
    ///
    /// Where the frame has the same color, such as on dark blue, both together look like a wider frame.
    ///
    /// - Parameters:
    ///   - palette: The colors of a control with such a line.
    ///   - ground: The surface on which it stands.
    @Test(arguments: lined, Ground.all.filter(\.appearance.hasMoreContrast))
    func setsSecondLinesApart(palette: ControlPalette, ground: Ground) {
        let colors = SeenColors(of: palette, on: ground)
        let contrast = Contrast(of: colors.innerLine, on: colors.ground)
        #expect(contrast.ratio >= ground.appearance.leastContrastOfShapes)
    }

    /// The words in a field are easy to read and its frame is easy to see, also if the answer is wrong.
    ///
    /// - Parameters:
    ///   - palette: The colors of a field that people can use.
    ///   - ground: The background of a page.
    @Test(arguments: fields, page)
    func makesFieldsEasyToUse(palette: ControlPalette, ground: Ground) {
        let colors = SeenColors(of: palette, on: ground)
        let words = Contrast(of: colors.words, on: colors.ground)
        let frame = Contrast(of: colors.frame, on: colors.surroundings)
        #expect(words.ratio >= ground.appearance.leastContrastOfWords)
        #expect(frame.ratio >= ground.appearance.leastContrastOfShapes)
    }

    /// A paint takes the color of its role from the surroundings, and as much of it as it should.
    @Test func followsTheSurroundings() {
        var environment = EnvironmentValues()
        environment.colorScheme = .dark
        let paint = Paint(.action, opacity: 0.5).resolve(in: environment).resolve(in: environment)
        let action = DbfColorRole.action.color(on: .page, in: environment.appearance).resolve(in: environment)
        #expect(paint.red == action.red)
        #expect(abs(paint.opacity - 0.5) < 0.001)
    }
}
