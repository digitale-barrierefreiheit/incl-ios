import SwiftUI

/// How a number looks that says how much is new or still waits.
struct CountLook: Equatable {
    /// The room between the number and the ends of its dot at the default text size.
    static let margins = EdgeInsets(
        top: 0,
        leading: DbfTokens.Sizes.space1 * 1.75,
        bottom: 0,
        trailing: DbfTokens.Sizes.space1 * 1.75
    )

    /// Whether the dot is dark blue, and white in dark mode, instead of yellow.
    let isQuiet: Bool

    /// Finds the colors of the number.
    ///
    /// - Parameter hasMoreContrast: Whether people have asked for more contrast.
    /// - Returns: The colors of the number, the dot and its frame.
    func palette(hasMoreContrast: Bool) -> Palette {
        Palette(
            words: isQuiet ? .background : .onAccent,
            fill: Paint(isQuiet ? .heading : .accent),
            frame: .edge(hasMoreContrast: hasMoreContrast),
            frameWidth: DbfTokens.Sizes.borderHairline
        )
    }
}
