import SwiftUI
import Testing

@testable import DbfUI

/// Controls are round where they point, like the stripes of the logo.
struct RoundedEndsTests {
    /// The bounds of a control as large as a button.
    private let bounds = CGRect(x: 0, y: 0, width: 200, height: 48)

    /// Finds the corners that a shape cuts off.
    ///
    /// - Parameters:
    ///   - shape: The shape.
    ///   - distance: How far from both edges the points lie that the shape would contain if a corner were
    ///     sharp.
    /// - Returns: The names of the rounded corners.
    private func roundedCorners(of shape: RoundedEnds, distance: CGFloat = 1) -> Set<String> {
        let path = shape.path(in: bounds)
        let corners = [
            "top leading": CGPoint(x: bounds.minX + distance, y: bounds.minY + distance),
            "top trailing": CGPoint(x: bounds.maxX - distance, y: bounds.minY + distance),
            "bottom leading": CGPoint(x: bounds.minX + distance, y: bounds.maxY - distance),
            "bottom trailing": CGPoint(x: bounds.maxX - distance, y: bounds.maxY - distance),
        ]
        return Set(corners.filter { !path.contains($0.value) }.keys)
    }

    /// Only the corners at the chosen ends are rounded.
    ///
    /// - Parameters:
    ///   - ends: The ends.
    ///   - corners: The corners at these ends.
    @Test(arguments: [
        (Edge.Set.trailing, ["top trailing", "bottom trailing"]),
        (.leading, ["top leading", "bottom leading"]),
        (.top, ["top leading", "top trailing"]),
        (.horizontal, ["top leading", "bottom leading", "top trailing", "bottom trailing"]),
        (Edge.Set(), []),
    ])
    func roundsTheChosenEnds(ends: Edge.Set, corners: [String]) {
        #expect(roundedCorners(of: RoundedEnds(ends)) == Set(corners))
    }

    /// The outline of a frame runs inside the control.
    @Test func growsInward() {
        let inner = RoundedEnds([]).inset(by: 2).path(in: bounds)
        #expect(!inner.contains(CGPoint(x: 1, y: 24)))
        #expect(inner.contains(CGPoint(x: 3, y: 24)))
    }

    /// The end of a high control is round like that of a button, not like a half circle of its height.
    @Test func keepsTheRadiusOfHighControls() {
        let path = RoundedEnds(.trailing).path(in: CGRect(x: 0, y: 0, width: 200, height: 200))
        #expect(path.contains(CGPoint(x: 199, y: 30)))
        #expect(!path.contains(CGPoint(x: 199, y: 1)))
    }

    /// A small label is less round than a button, so that its ends do not cut into words on two lines.
    @Test func takesASmallerRadius() {
        let path = RoundedEnds(.trailing, radius: 10).path(in: bounds)
        #expect(path.contains(CGPoint(x: 199, y: 12)))
        #expect(!path.contains(CGPoint(x: 199, y: 1)))
    }
}
