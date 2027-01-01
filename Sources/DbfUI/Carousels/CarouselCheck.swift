/// Finds out whether people can use what an app shows in a carousel.
struct CarouselCheck {
    /// How many items people like to look at one after the other.
    private static let usefulCount = 3...7

    /// How many pictures they may be if a number says where people are, instead of dots.
    private static let usefulCountOfNumberedPictures = 3...15

    /// How many items the app has.
    let itemCount: Int

    /// What each view in the list is for.
    ///
    /// A picture has no kind.
    let kinds: [CardKind?]

    /// Whether a number says where people are, instead of dots.
    let showsWords: Bool

    /// What is wrong.
    var misuses: [Misuse] {
        let arePicturesNumbered = showsWords && kinds.allSatisfy { $0 == nil }
        let limits = arePicturesNumbered ? Self.usefulCountOfNumberedPictures : Self.usefulCount
        return Misuse.found([
            .carouselCount: !limits.contains(itemCount),
            .carouselContent: kinds.count != itemCount,
            .mixedDestinations: kinds.contains(.link) && kinds.contains(.plain),
        ])
    }
}
