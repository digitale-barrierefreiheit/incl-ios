import CoreGraphics

/// Where the words of a row and the mark at its end stand.
///
/// If the words get higher beside the mark than they are alone, large text would break a long word there. The
/// mark then stands below them.
struct MarkedRow {
    /// The place of the words.
    let words: CGRect

    /// The place of the mark.
    let mark: CGRect

    /// How high the row is.
    var height: CGFloat { max(words.maxY, mark.maxY) }

    /// Places the words and the mark.
    ///
    /// - Parameters:
    ///   - width: How wide the row is.
    ///   - mark: The size of the mark.
    ///   - gap: The room between both.
    ///   - isRoomScarce: Whether large text fills a line with a few letters.
    ///   - heightOfWords: How high the words are in lines of a width.
    init(
        width: CGFloat,
        mark: CGSize,
        gap: CGFloat,
        isRoomScarce: Bool,
        heightOfWords: (_ width: CGFloat) -> CGFloat
    ) {
        let widthBeside = max(0, width - gap - mark.width)
        let (heightBeside, heightAlone) = (heightOfWords(widthBeside), heightOfWords(width))
        let markStart = width - mark.width
        if isRoomScarce, heightAlone < heightBeside {
            words = CGRect(x: 0, y: 0, width: width, height: heightAlone)
            self.mark = CGRect(origin: CGPoint(x: markStart, y: heightAlone + gap), size: mark)
        } else {
            let highest = max(heightBeside, mark.height)
            words = CGRect(x: 0, y: (highest - heightBeside) / 2, width: widthBeside, height: heightBeside)
            self.mark = CGRect(origin: CGPoint(x: markStart, y: (highest - mark.height) / 2), size: mark)
        }
    }
}
