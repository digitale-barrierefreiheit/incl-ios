import CoreGraphics
import Testing

@testable import DbfUI

/// The parts of a carousel share the room that it has, and what people look at gets most of it.
struct CarouselArrangementTests {
    /// Arranges a carousel.
    ///
    /// - Parameters:
    ///   - plan: What the carousel shows.
    ///   - width: The width of its place.
    ///   - windowHeight: The height of the window.
    ///   - textScale: How large the person reads.
    /// - Returns: How its parts share the room.
    private func arrange(
        _ plan: CarouselPlan,
        within width: CGFloat,
        windowHeight: CGFloat = 1_000,
        textScale: CGFloat = 1
    ) -> CarouselArrangement {
        plan.arrangement(
            in: CarouselRoom(width: width, windowHeight: windowHeight, textScale: textScale)
        )
    }

    /// Arrows would hide more than a quarter of a small picture, so they stand below it there.
    ///
    /// - Parameters:
    ///   - width: The width of the carousel.
    ///   - arrows: Where the arrows stand.
    @Test(arguments: [
        (CGFloat(480), ArrowPlace.onPictures), (479, .besideDots), (228, .besideDots), (227, .belowDots),
    ])
    func movesTheArrows(width: CGFloat, arrows: ArrowPlace) {
        let arrangement = arrange(CarouselPlan(itemCount: 5), within: width)
        #expect(arrangement.arrows == arrows)
        #expect(arrangement.listWidth == width)
        #expect(arrangement.itemsInView == 1)
    }

    /// Dots grow by whole points, so that all of them look the same on every screen.
    @Test func drawsDotsInWholePoints() {
        let sides = [0.8, 1, 1.12, 3.1].map { scale in
            CarouselRoom(width: 320, windowHeight: 640, textScale: scale).dotSide
        }
        #expect(sides == [10, 12, 13, 37])
    }

    /// With large text, arrows and dots are larger, too, and a carousel gets narrow for them sooner.
    @Test func growsWithTheText() {
        #expect(arrange(CarouselPlan(itemCount: 5), within: 900, textScale: 2).arrows == .besideDots)
        #expect(arrange(CarouselPlan(itemCount: 5), within: 400, textScale: 2).arrows == .belowDots)
    }

    /// Below a narrow list, both arrows have room beside each other, however large the letters are.
    ///
    /// - Parameters:
    ///   - listWidth: The width of the list, such as in the low window of a phone that lies on its side.
    ///   - textScale: How large the person reads.
    ///   - side: The width and the height of an arrow.
    @Test(arguments: [(CGFloat(300), CGFloat(1), CGFloat(48)), (300, 3, 132), (212, 3, 88)])
    func keepsArrowsApart(listWidth: CGFloat, textScale: CGFloat, side: CGFloat) {
        let room = CarouselRoom(width: 700, windowHeight: 402, textScale: textScale)
        #expect(room.arrowSide(at: listWidth) == side)
    }

    /// In a low window, the whole carousel gets narrower, so that people see a picture as a whole.
    @Test func keepsPicturesInLowWindows() {
        let arrangement = arrange(CarouselPlan(itemCount: 5, format: 2), within: 800, windowHeight: 400)
        #expect(arrangement.listWidth == 560)
        #expect(arrangement.arrows == .onPictures)
        let cards = CarouselPlan(itemCount: 5, format: nil)
        #expect(arrange(cards, within: 500, windowHeight: 100).listWidth == 372)
    }

    /// Arrows that must not hide anything take their room from the list, as long as there is enough.
    @Test func putsArrowsBesidePictures() {
        let plan = CarouselPlan(itemCount: 5, areArrowsBeside: true)
        #expect(arrange(plan, within: 480).arrows == .besideList)
        #expect(arrange(plan, within: 480).listWidth == 360)
        #expect(arrange(plan, within: 479).arrows == .besideDots)
        #expect(arrange(plan, within: 479).listWidth == 479)
    }

    /// Cards stand side by side as they do in a list, and arrows always stand beside them.
    ///
    /// - Parameters:
    ///   - width: The width of the carousel.
    ///   - arrows: Where the arrows stand.
    ///   - count: How many cards people see side by side.
    @Test(arguments: [
        (CGFloat(361), ArrowPlace.besideDots, 1), (735, .besideList, 1), (736, .besideList, 2),
        (1_055, .besideList, 2), (1_056, .besideList, 3),
    ])
    func setsCardsSideBySide(width: CGFloat, arrows: ArrowPlace, count: Int) {
        let arrangement = arrange(CarouselPlan(itemCount: 5, format: nil), within: width)
        #expect(arrangement.arrows == arrows)
        #expect(arrangement.itemsInView == count)
    }

    /// Cards that all have room stand there like every list of cards, and nothing leads on.
    @Test func leavesOutArrowsThatLeadNowhere() {
        let plan = CarouselPlan(itemCount: 3, format: nil)
        let arrangement = arrange(plan, within: 928)
        #expect(arrangement.arrows == nil)
        #expect(arrangement.itemsInView == 3)
        #expect(arrangement.listWidth == 928)
        #expect(arrange(plan, within: 927).arrows == .besideList)
        #expect(arrange(CarouselPlan(itemCount: 1), within: 400).arrows == nil)
    }

    /// Beside a picture with words below it, the beginning of the next one shows.
    @Test func showsWhatComesNext() {
        let slides = CarouselPlan(itemCount: 13, format: 2, showsWords: true)
        let arrangement = arrange(slides, within: 500)
        #expect(arrangement.arrows == nil)
        #expect(arrangement.listWidth == 500)
        #expect(arrangement.share == 0.88)
        #expect(arrange(slides, within: 2_000, windowHeight: 440).listWidth == 700)
    }

    /// The gap between two pictures is a share of the list, so that the next one shows at every width.
    @Test func sharesTheWidthAmongItems() {
        let pictures = arrange(CarouselPlan(itemCount: 13, showsWords: true), within: 500)
        #expect(pictures.gap == 10)
        #expect(abs(pictures.itemWidth - 440) < 0.001)
        #expect(abs(pictures.roomBehindItems - 60) < 0.001)
        let cards = arrange(CarouselPlan(itemCount: 5, format: nil), within: 1_056)
        #expect(cards.gap == 24)
        #expect(abs(cards.itemWidth * 3 + 48 - cards.listWidth) < 0.001)
        #expect(cards.roomBehindItems == 0)
    }
}
