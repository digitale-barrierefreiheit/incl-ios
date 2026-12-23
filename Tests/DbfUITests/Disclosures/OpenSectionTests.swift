import Foundation
import SwiftUI
import Testing

@testable import DbfUI

/// At most one section of an accordion is open.
struct OpenSectionTests {
    /// A section that opens closes the former one.
    @Test func closesTheFormerSection() {
        var isFormerOpen = true
        var openSection = OpenSection()
        openSection.change(to: UUID(), at: nil) { isFormerOpen = false }
        #expect(isFormerOpen)
        openSection.change(to: UUID(), at: nil) {}
        #expect(!isFormerOpen)
    }

    /// A section that people have closed and open again stays open.
    @Test func neverClosesASectionForItself() {
        let section = UUID()
        var isOpen = true
        var openSection = OpenSection()
        openSection.change(to: section, at: nil) { isOpen = false }
        openSection.change(to: section, at: nil) { isOpen = false }
        #expect(isOpen)
    }

    /// The page holds a title only where another section closes and may move it.
    @Test func holdsTheTitleWhenAnotherSectionCloses() {
        var openSection = OpenSection()
        openSection.change(to: UUID(), at: .top) {}
        #expect(openSection.heldPlace == nil)
        openSection.change(to: UUID(), at: .center) {}
        #expect(openSection.heldPlace == .center)
    }

    /// Nothing holds a title that nobody sees.
    @Test func leavesAnInvisibleTitleAlone() {
        var openSection = OpenSection()
        openSection.change(to: UUID(), at: .top) {}
        openSection.change(to: UUID(), at: .center) {}
        openSection.change(to: UUID(), at: nil) {}
        #expect(openSection.heldPlace == nil)
    }
}
