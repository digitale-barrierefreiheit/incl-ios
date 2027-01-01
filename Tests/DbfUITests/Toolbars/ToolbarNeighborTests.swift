import Testing

@testable import DbfUI

/// People see where one button of a block ends and the next one begins.
struct ToolbarNeighborTests {
    /// In a block, a line parts two buttons that are on, because the one that both share hardly shows then.
    ///
    /// Somebody who uses one of them already sees where it ends.
    @Test func partsTwoThatAreOn() {
        let blocks = ToolbarStyle(look: .inBlocks)
        let isOn = ToolbarButtonState(isOn: true, toolbar: blocks)
        #expect(isOn.isParted(from: isOn))
        #expect(!isOn.isParted(from: ToolbarButtonState(isOn: false, toolbar: blocks)))
        #expect(!isOn.isParted(from: nil))
        #expect(!ToolbarButtonState(isOn: true, isTouched: true, toolbar: blocks).isParted(from: isOn))
        #expect(!ToolbarButtonState(isOn: true).isParted(from: ToolbarButtonState(isOn: true)))
    }

    /// A button that somebody uses lies above its neighbors, and one that can do nothing below them, because
    /// they share a line.
    @Test func ordersNeighbors() {
        let resting = ToolbarButtonState()
        let gray = ToolbarButtonState(isAvailable: false)
        let touched = ToolbarButtonState(isTouched: true)
        let explained = ToolbarButtonState(isAvailable: false, isExplained: true)
        #expect(gray.layer < resting.layer)
        #expect(resting.layer < touched.layer)
        #expect(touched.layer == explained.layer)
    }
}
