import DbfTestSupport
import SwiftUI
import Testing

@testable import DbfUI

/// People can tell the buttons of a toolbar apart from it, whatever they are and whatever happens to them.
struct ToolbarButtonStateTests {
    /// A button on the background of a page, as people see it.
    struct Sight {
        /// What the button is and what happens to it.
        let state: ToolbarButtonState

        /// The page around the toolbar.
        let page: Ground

        /// The colors of the button.
        var colors: SeenColors { SeenColors(of: state.palette, on: page) }
    }

    /// The pages on which toolbars stand.
    private static let pages = Ground.all.filter { $0.surface == .page }

    /// Every button that people can use, in light and dark mode, with and without more contrast.
    private static let usable = sights(isAvailable: true)

    /// Every button that can do nothing now.
    private static let unavailable = sights(isAvailable: false)

    /// Collects buttons in all of their states.
    ///
    /// - Parameter isAvailable: Whether the buttons can do something.
    /// - Returns: Each of them on each page.
    private static func sights(isAvailable: Bool) -> [Sight] {
        pages.flatMap { page in
            [nil, false, true].flatMap { isOn in
                [false, true].flatMap { isTouched in
                    [DbfToolbarLook.separate, .inFrame].map { look in
                        let hasMoreContrast = page.appearance.hasMoreContrast
                        let toolbar = ToolbarStyle(look: look, hasMoreContrast: hasMoreContrast)
                        let state = ToolbarButtonState(
                            isOn: isOn,
                            isAvailable: isAvailable,
                            isTouched: isTouched,
                            isExplained: false,
                            toolbar: toolbar
                        )
                        return Sight(state: state, page: page)
                    }
                }
            }
        }
    }

    /// The words are easy to read.
    ///
    /// - Parameter sight: A button that people can use.
    @Test(arguments: usable)
    func makesWordsEasyToRead(sight: Sight) {
        let contrast = Contrast(of: sight.colors.words, on: sight.colors.ground)
        #expect(contrast.ratio >= sight.page.appearance.leastContrastOfWords)
    }

    /// A button that has a line or is on is easy to find on the surface of the toolbar.
    ///
    /// - Parameter sight: A button that people can use.
    @Test(arguments: usable.filter { !$0.state.toolbar.hidesLines || $0.state.isOn == true })
    func makesButtonsEasyToFind(sight: Sight) {
        let toolbar = sight.page.color(of: sight.state.toolbar.surface)
        let ratios = [sight.colors.ground, sight.colors.frame].map { Contrast(of: $0, on: toolbar).ratio }
        #expect(ratios.contains { $0 >= sight.page.appearance.leastContrastOfShapes })
    }

    /// Where no line surrounds a button, its words have less than half of the contrast of the others while it
    /// can do nothing.
    ///
    /// So people see it without telling blue from gray.
    ///
    /// - Parameters:
    ///   - page: The page around the toolbar.
    ///   - isOn: Whether the button is off, or nothing if it starts an action.
    @Test(arguments: pages.filter { !$0.appearance.hasMoreContrast }, [nil, false])
    func fadesWordsWithoutLines(page: Ground, isOn: Bool?) {
        let ratios = [true, false].map { isAvailable in
            let toolbar = ToolbarStyle(look: .inFrame)
            let state = ToolbarButtonState(isOn: isOn, isAvailable: isAvailable, toolbar: toolbar)
            return Contrast(of: page.color(of: state.palette.words), on: page.color(of: .background)).ratio
        }
        #expect(ratios[0] > 2 * ratios[1])
    }

    /// While a button can do nothing, the toolbar shines through it, unless it is on.
    ///
    /// - Parameter sight: A button that can do nothing now.
    @Test(arguments: unavailable)
    func stepsBackWhileUnavailable(sight: Sight) {
        let palette = sight.state.palette
        #expect(palette.ground == .clear)
        #expect(palette.fill == (sight.state.isOn == true ? Paint(.selectedDisabled) : .clear))
        #expect([.clear, Paint(.borderDisabled)].contains(palette.frame))
    }

    /// In a frame, the buttons have no lines of their own until somebody touches them.
    @Test func drawsLinesInAFrameOnlyOnTouch() {
        let toolbar = ToolbarStyle(look: .inFrame)
        let resting = ToolbarButtonState(toolbar: toolbar).palette
        #expect(resting.frame == .clear)
        #expect(ToolbarButtonState(isTouched: true, toolbar: toolbar).palette.frame == Paint(.linkHover))
        #expect(ToolbarButtonState(isOn: true, toolbar: toolbar).palette.frame == .clear)
    }

    /// While people read why a button can do nothing, a strong frame shows to which button the sentence
    /// belongs.
    ///
    /// - Parameters:
    ///   - look: The form of the toolbar.
    ///   - isOn: Whether the button is on, or nothing if it starts an action.
    @Test(arguments: DbfToolbarLook.allCases, [nil, false, true])
    func marksTheExplainedButton(look: DbfToolbarLook, isOn: Bool?) {
        let state = ToolbarButtonState(
            isOn: isOn,
            isAvailable: false,
            isExplained: true,
            toolbar: ToolbarStyle(look: look)
        )
        #expect(state.palette.frame == Paint(.text))
        #expect(state.palette.frameWidth == 2 * DbfTokens.Sizes.borderControl)
    }
}
