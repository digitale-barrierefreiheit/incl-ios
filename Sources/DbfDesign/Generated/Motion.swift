import SwiftUI

/// Written by `Scripts/import-design-system.sh` from the tokens of the design system.
extension DbfTokens {
    /// How long motions take, in seconds, and the curves that they follow.
    public enum Motion {
        /// Disclosure, menus.
        ///
        /// Token `motion.duration.moderate`.
        public static let moderate = 0.24

        /// State changes: hover, press.
        ///
        /// Token `motion.duration.quick`.
        public static let quick = 0.12

        /// Delay between ring segments when the ring draws itself.
        ///
        /// Token `motion.duration.segment`.
        public static let segment = 0.09

        /// Token `motion.easing.exit`.
        public static let exit = UnitCurve.bezier(
            startControlPoint: UnitPoint(x: 0.3, y: 0),
            endControlPoint: UnitPoint(x: 1, y: 1)
        )

        /// Token `motion.easing.standard`.
        public static let standard = UnitCurve.bezier(
            startControlPoint: UnitPoint(x: 0.2, y: 0),
            endControlPoint: UnitPoint(x: 0, y: 1)
        )
    }
}
