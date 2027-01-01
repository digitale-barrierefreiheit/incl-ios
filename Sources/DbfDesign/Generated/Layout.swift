import SwiftUI

/// Written by `Scripts/import-design-system.sh` from the tokens of the design system.
extension DbfTokens {
    /// The share of a width or a height that something takes, such as a carousel's picture.
    public enum Layout {
        /// The part between two pictures of a Carousel: about 7 px on a phone and 12 px in a column of text.
        /// A gap that stays the same would leave hardly anything of the next picture on a phone.
        ///
        /// Token `layout.carousel-gap-share`.
        public static let carouselGapShare: CGFloat = 0.02

        /// In the variant of a Carousel with words on its buttons: the part of the width that one picture
        /// takes. The next one shows in the rest and is cut off, so that people see that more follows.
        ///
        /// Token `layout.carousel-share`.
        public static let carouselShare: CGFloat = 0.88

        /// The ring beside the number of a goal, as a multiple of the size of the number: as high as the
        /// number and the first line below it.
        ///
        /// Token `layout.goal-ring-share`.
        public static let goalRingShare: CGFloat = 1.6

        /// The most that a picture of a Carousel takes of the height of the window, so that with text of the
        /// usual size its buttons stand in view with it.
        ///
        /// Token `layout.picture-height-share`.
        public static let pictureHeightShare: CGFloat = 0.7
    }
}
