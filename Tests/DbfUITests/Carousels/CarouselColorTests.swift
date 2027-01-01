import DbfTestSupport
import SwiftUI
import Testing

@testable import DbfUI

/// People see the arrows and the dots of a carousel on every surface, and the arrows also on every picture.
struct CarouselColorTests {
    /// The colors of the arrows, whether somebody touches them or not.
    private static let arrows: [Palette] = [false, true].map { isTouched in
        DbfButtonVariant.secondary
            .palette(isTouched: isTouched, hasMoreContrast: false)
            .covering(with: .background)
    }

    /// The surfaces on which a carousel may stand.
    private static let grounds = Ground.all.filter { $0.surface != .emphasis }

    /// An arrow and its frame stand out from their own surface, whatever picture lies below it.
    ///
    /// - Parameters:
    ///   - palette: The colors of the arrow.
    ///   - ground: The surface on which the carousel stands.
    @Test(arguments: arrows, grounds)
    func makesArrowsEasyToFind(palette: Palette, ground: Ground) {
        let colors = SeenColors(of: palette, on: ground)
        let arrow = Contrast(of: colors.words, on: colors.ground)
        let frame = Contrast(of: colors.frame, on: colors.ground)
        #expect(palette.ground.opacity == 1)
        #expect(arrow.ratio >= ground.appearance.leastContrastOfWords)
        #expect(frame.ratio >= ground.appearance.leastContrastOfShapes)
    }

    /// People can still tell the direction of an arrow that leads nowhere, although WCAG asks for nothing.
    ///
    /// - Parameter ground: The surface on which the carousel stands.
    @Test(arguments: grounds)
    func keepsUnavailableArrowsReadable(ground: Ground) {
        let palette = DbfButtonVariant.secondary.unavailablePalette.covering(with: .surfaceDisabled)
        let colors = SeenColors(of: palette, on: ground)
        #expect(palette.ground.opacity == 1)
        #expect(Contrast(of: colors.words, on: colors.ground).ratio >= 4.5)
    }

    /// The dots are easy to see, whether they are filled or not.
    ///
    /// - Parameters:
    ///   - role: The color of a dot.
    ///   - ground: The surface on which the carousel stands.
    @Test(arguments: [DbfColorRole.action, .borderControl], grounds)
    func makesDotsEasyToFind(role: DbfColorRole, ground: Ground) {
        let contrast = Contrast(of: ground.color(of: role), on: ground.color(of: .background))
        #expect(contrast.ratio >= ground.appearance.leastContrastOfShapes)
    }
}
