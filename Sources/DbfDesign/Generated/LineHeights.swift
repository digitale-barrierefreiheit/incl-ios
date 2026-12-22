import SwiftUI

/// Written by `Scripts/import-design-system.sh` from the tokens of the design system.
extension DbfTokens {
    /// The distances from line to line, as multiples of the font size.
    public enum LineHeights {
        /// Token `text.line-height.body`.
        public static let body: CGFloat = 1.55

        /// Token `text.line-height.display`.
        public static let display: CGFloat = 1.05

        /// Token `text.line-height.heading`.
        public static let heading: CGFloat = 1.15

        /// Token `text.line-height.lead`.
        public static let lead: CGFloat = 1.45
    }
}
