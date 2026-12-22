import SwiftUI

/// Written by `Scripts/import-design-system.sh` from the tokens of the design system.
extension DbfTokens {
    /// The shares of a color that a control mixes into its surface, as an opacity.
    public enum Tint {
        /// Under a pointer, the secondary button, toggle buttons and segments that are off mix this share of
        /// the color of their words into their surface, and so do the empty track of a switch and a
        /// possibility in the open list of a dropdown (D-081, proposed) – the opacity of the state layer for
        /// hover in Material 3.
        ///
        /// Token `tint.hover`.
        public static let hover: Double = 0.08
    }
}
