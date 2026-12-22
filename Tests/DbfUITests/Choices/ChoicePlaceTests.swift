import SwiftUI
import Testing

@testable import DbfUI

/// Controls that belong together form one shape.
struct ChoicePlaceTests {
    /// Only the outer ends of a group are round.
    ///
    /// - Parameters:
    ///   - place: The place of a control in its group.
    ///   - ends: The rounded ends.
    @Test(arguments: [
        (ChoicePlace(), Edge.Set.horizontal),
        (ChoicePlace(arrangement: .row, isLast: false), .leading),
        (ChoicePlace(arrangement: .row, isFirst: false, isLast: false), Edge.Set()),
        (ChoicePlace(arrangement: .row, isFirst: false), .trailing),
        (ChoicePlace(arrangement: .column, isLast: false), .top),
        (ChoicePlace(arrangement: .column, isFirst: false), .bottom),
    ])
    func roundsTheOuterEnds(place: ChoicePlace, ends: Edge.Set) {
        #expect(place.roundedEnds == ends)
    }

    /// Every control keeps 44 × 44 points for itself, although neighbors share a line.
    ///
    /// - Parameter arrangement: How the controls stand beside each other.
    @Test(arguments: [ChoicePlace.Arrangement.apart, .row, .column])
    func keepsTargetsLargeEnough(arrangement: ChoicePlace.Arrangement) {
        let inner = ChoicePlace(arrangement: arrangement, isFirst: false, isLast: false).smallestSize
        let sharedWidth = arrangement == .column ? 0 : ChoicePlace.divider
        let sharedHeight = arrangement == .column ? ChoicePlace.divider : 0
        #expect(inner.width - sharedWidth >= 44)
        #expect(inner.height - sharedHeight >= 44)
    }
}
