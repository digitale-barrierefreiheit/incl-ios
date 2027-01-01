import SwiftUI

/// The title of a section that stays in its place, while something above it disappears.
struct HeldTitle: Equatable {
    /// What tells the section apart from the others.
    let section: UUID

    /// The place in the window.
    let place: UnitPoint
}
