import SwiftUI

/// The part of a circle between two angles, which count clockwise from the top.
nonisolated struct Sector: Shape {
    /// The angle in degrees at which the part begins.
    let start: Double

    /// The angle in degrees at which it ends.
    let end: Double

    /// The part stays where it is, as the logo does, also where people read from right to left.
    var layoutDirectionBehavior: LayoutDirectionBehavior { .fixed }

    /// Draws the part.
    ///
    /// - Parameter rect: The bounds of a picture, of which the part reaches into every corner.
    /// - Returns: The outline.
    func path(in rect: CGRect) -> Path {
        let center = CGPoint(x: rect.midX, y: rect.midY)
        return Path { path in
            path.move(to: center)
            path.addArc(
                center: center,
                radius: hypot(rect.width, rect.height) / 2,
                startAngle: .degrees(start - 90),
                endAngle: .degrees(end - 90),
                clockwise: false
            )
            path.closeSubpath()
        }
    }
}
