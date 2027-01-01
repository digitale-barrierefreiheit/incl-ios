/// The list that says how far the ring of the logo is filled for a goal.
struct GoalRingFile {
    /// The angles, from none of the segments to all of them.
    private let angles: [DesignToken]

    /// Selects the angles.
    ///
    /// - Parameter tokens: The tokens of the ring.
    init(tokens: [DesignToken]) {
        angles = tokens.filter { $0.path.starts(with: ["ring", "filled"]) }
    }

    /// Writes the list in Swift.
    var source: String {
        """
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
                public static let filledFrom: [Double] = [\(values)]
            }
        }

        """
    }

    /// The angles one after the other, as Swift writes them.
    private var values: String {
        angles.compactMap { SwiftValue($0.value)?.description }.joined(separator: ", ")
    }
}
