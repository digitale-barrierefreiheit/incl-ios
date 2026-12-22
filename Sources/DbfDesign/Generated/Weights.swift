import SwiftUI

/// Written by `Scripts/import-design-system.sh` from the tokens of the design system.
extension DbfTokens {
    /// How strong letters are, on the scale of OpenType fonts.
    public enum Weights {
        /// Headings.
        ///
        /// Token `font.weight.bold`.
        public static let bold: CGFloat = 700

        /// Display headlines only, never running text.
        ///
        /// Token `font.weight.extrabold`.
        public static let extrabold: CGFloat = 800

        /// Token `font.weight.regular`.
        public static let regular: CGFloat = 400

        /// Emphasis in running text, labels, buttons.
        ///
        /// Token `font.weight.semibold`.
        public static let semibold: CGFloat = 600
    }
}
