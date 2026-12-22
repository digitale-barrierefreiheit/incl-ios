import SwiftUI

/// Colors in the notation of the design system.
extension Color {
    /// Creates a color from the digits by which the design system names it.
    ///
    /// - Parameter hex: Red, green and blue with two hexadecimal digits each, such as `0x1D71B8`.
    init(hex: UInt32) {
        self.init(
            .sRGB,
            red: Self.share(of: hex >> 16),
            green: Self.share(of: hex >> 8),
            blue: Self.share(of: hex)
        )
    }

    /// The share of a part in the light of a color.
    ///
    /// - Parameter digits: Hexadecimal digits, the last two of which belong to the part.
    /// - Returns: A number from 0 to 1.
    private static func share(of digits: UInt32) -> Double {
        Double(digits & 0xFF) / 255
    }
}
