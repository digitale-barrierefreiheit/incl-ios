import SwiftUI

/// Written by `Scripts/import-design-system.sh` from the tokens of the design system.
extension DbfTokens {
    /// How wide text may run, as multiples of its font size.
    public enum Measures {
        /// Short descriptions beside a title, e.g. in the entry list.
        ///
        /// Token `text.measure.caption`.
        public static let caption: CGFloat = 22

        /// Leichte Sprache: at most about 45 characters per line.
        ///
        /// Token `text.measure.easy`.
        public static let easy: CGFloat = 24

        /// Labels under key figures: room for a short sentence in three lines at most. Also the greatest
        /// width of a tooltip.
        ///
        /// Token `text.measure.label`.
        public static let label: CGFloat = 18

        /// About 70 characters of Inter; WCAG 1.4.8 limit is 80.
        ///
        /// Token `text.measure.reading`.
        public static let reading: CGFloat = 34

        /// The widest row with its words at the start and its control at the end, such as a switch: 432 px at
        /// the default text size, as wide as on a large phone. Longer words wrap. Also the width of a popover
        /// and the greatest width of a callout.
        ///
        /// Token `text.measure.setting`.
        public static let setting: CGFloat = 24
    }
}
