import SwiftUI

/// Written by `Scripts/import-design-system.sh` from the tokens of the design system.
extension DbfTokens {
    /// The room between letters, as a share of the font size.
    public enum Tracking {
        /// All-caps labels (max. three words).
        ///
        /// Token `text.tracking.caps`.
        public static let caps: CGFloat = 0.07

        /// Inter Display at display sizes; never tighter.
        ///
        /// Token `text.tracking.display`.
        public static let display: CGFloat = -0.01
    }
}
