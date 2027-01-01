import SwiftUI

/// Written by `Scripts/import-design-system.sh` from the tokens of the design system.
extension DbfTokens {
    /// The shares of a color that lies over another one, as an opacity.
    public enum Tint {
        /// The quiet label of a Badge mixes this share of the color of the text into its surface: enough to
        /// be seen on the page, on both bands and in cards, and pale enough for words at 7:1. In a Rich Text
        /// Editor it marks words in another language, which nobody sees otherwise.
        ///
        /// Token `tint.badge`.
        public static let badge: Double = 0.1

        /// Under a pointer, the secondary button, toggle buttons and segments that are off mix this share of
        /// the color of their words into their surface, and so do the empty track of a switch and a
        /// possibility in the open list of a dropdown – the opacity of the state layer for hover in Material
        /// 3.
        ///
        /// Token `tint.hover`.
        public static let hover: Double = 0.08
    }
}
