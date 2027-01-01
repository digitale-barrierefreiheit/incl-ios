import CoreGraphics
import Testing

@testable import DbfUI

/// Arrows and dots stay at the same place, whatever the list shows.
struct ArrowsAndDotsTests {
    /// Places the parts of a carousel whose list is 90 points higher than its pictures.
    ///
    /// - Parameters:
    ///   - arrows: Where the arrows stand.
    ///   - pictureHeight: The height of a picture, or nothing for cards.
    /// - Returns: The frames of the list, of both arrows and of the dots.
    private func frames(with arrows: ArrowPlace, pictureHeight: CGFloat? = 300) -> [CGRect] {
        ArrowsAndDots(arrows: arrows, side: 48, pictureHeight: pictureHeight, textScale: 1)
            .frames(list: CGSize(width: 600, height: 390), dots: CGSize(width: 108, height: 12))
    }

    /// On a picture, the arrows stand in the middle of its height, also above a caption.
    @Test func putsArrowsOnPictures() {
        #expect(
            frames(with: .onPictures) == [
                CGRect(x: 0, y: 0, width: 600, height: 390),
                CGRect(x: 12, y: 126, width: 48, height: 48),
                CGRect(x: 540, y: 126, width: 48, height: 48),
                CGRect(x: 246, y: 406, width: 108, height: 12),
            ]
        )
    }

    /// Beside a picture, the arrows are as far away as they would be from its edge.
    @Test func putsArrowsBesidePictures() {
        #expect(
            frames(with: .besideList) == [
                CGRect(x: 60, y: 0, width: 600, height: 390),
                CGRect(x: 0, y: 126, width: 48, height: 48),
                CGRect(x: 672, y: 126, width: 48, height: 48),
                CGRect(x: 306, y: 406, width: 108, height: 12),
            ]
        )
    }

    /// Beside cards, the arrows stand in the middle of the highest one, a little further away.
    @Test func putsArrowsBesideCards() {
        let frames = frames(with: .besideList, pictureHeight: nil)
        #expect(frames[0].minX == 64)
        #expect(frames[1] == CGRect(x: 0, y: 171, width: 48, height: 48))
        #expect(frames[2] == CGRect(x: 680, y: 171, width: 48, height: 48))
    }

    /// Below a small picture, the arrows stand at both ends of the dots.
    @Test func putsArrowsBesideDots() {
        let frames = frames(with: .besideDots)
        #expect(frames[1] == CGRect(x: 0, y: 406, width: 48, height: 48))
        #expect(frames[2] == CGRect(x: 552, y: 406, width: 48, height: 48))
        #expect(frames[3] == CGRect(x: 246, y: 424, width: 108, height: 12))
    }

    /// Where the dots need the whole width, the arrows stand below them.
    @Test func putsArrowsBelowDots() {
        let frames = frames(with: .belowDots)
        #expect(frames[1] == CGRect(x: 0, y: 434, width: 48, height: 48))
        #expect(frames[2] == CGRect(x: 552, y: 434, width: 48, height: 48))
        #expect(frames[3] == CGRect(x: 246, y: 406, width: 108, height: 12))
    }
}
