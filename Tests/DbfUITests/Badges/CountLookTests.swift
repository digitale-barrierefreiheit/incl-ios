import DbfTestSupport
import SwiftUI
import Testing

@testable import DbfUI

/// People see how much is new, without a color that warns them.
struct CountLookTests {
    /// The number is easy to read in its dot, wherever it stands.
    ///
    /// - Parameters:
    ///   - isQuiet: Whether the dot is dark blue instead of yellow.
    ///   - ground: The surface on which it stands.
    @Test(arguments: [false, true], Ground.all)
    func makesTheNumberEasyToRead(isQuiet: Bool, ground: Ground) {
        let palette = CountLook(isQuiet: isQuiet).palette(hasMoreContrast: ground.appearance.hasMoreContrast)
        let colors = SeenColors(of: palette, on: ground)
        let contrast = Contrast(of: colors.words, on: colors.ground)
        #expect(contrast.ratio >= ground.appearance.leastContrastOfWords)
    }

    /// The dot is yellow, or in the color of headings if several entries nearly always have one.
    @Test func hasTheColorOfTheLogo() {
        #expect(CountLook(isQuiet: false).palette(hasMoreContrast: false).fill == Paint(.accent))
        #expect(CountLook(isQuiet: true).palette(hasMoreContrast: false).fill == Paint(.heading))
    }

    /// Whoever has asked for more contrast sees a line around the dot.
    ///
    /// - Parameter isQuiet: Whether the dot is dark blue instead of yellow.
    @Test(arguments: [false, true])
    func showsWhereTheDotEnds(isQuiet: Bool) {
        #expect(CountLook(isQuiet: isQuiet).palette(hasMoreContrast: false).frame == .clear)
        #expect(CountLook(isQuiet: isQuiet).palette(hasMoreContrast: true).frame != .clear)
    }
}
