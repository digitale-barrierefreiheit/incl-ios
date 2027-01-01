import SwiftUI

/// Written by `Scripts/import-design-system.sh` from the tokens of the design system.
extension DbfTokens {
    /// How far the ring of the logo is filled for a goal that people reach together.
    public enum Ring {
        /// The angles in degrees, clockwise from the top, from which the ring is filled up to 360.
        ///
        /// The first one fills none of the nine segments, the last one all of them.
        ///
        /// Tokens `ring.filled`.
        public static let filledFrom: [Double] = [360, 331, 307, 269, 233.5, 209, 181, 152.5, 128, 90]
    }
}
