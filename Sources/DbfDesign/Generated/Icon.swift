import SwiftUI

/// Written by `Scripts/import-design-system.sh` from the tokens of the design system.
extension DbfTokens {
    /// The sizes of symbols next to text, as multiples of its font size.
    public enum Icon {
        /// Symbol next to a label: on the 24-unit grid its 2-unit stroke balances Inter SemiBold.
        ///
        /// Token `icon.scale.default`.
        public static let scaleDefault: CGFloat = 1.25

        /// Rare: a symbol inside running text in Inter Regular.
        ///
        /// Token `icon.scale.inline`.
        public static let scaleInline: CGFloat = 1.125

        /// Status symbol of a notice: 24 px next to the 16 px label. Also the arrows of a Carousel, 27 px: a
        /// narrow tip looks smaller than other symbols.
        ///
        /// Token `icon.scale.status`.
        public static let scaleStatus: CGFloat = 1.5
    }
}
