import Foundation
import SwiftUI
import Testing

@testable import DbfUI

/// An accordion knows which of its sections is open, and which title its page has to hold.
@MainActor
struct OpenSectionTests {
    /// The only section that is open.
    private let openSection = OpenSection()

    /// The section that has opened last is the only one.
    @Test func knowsTheLastSection() {
        #expect(openSection.id == nil)
        for section in [UUID(), UUID()] {
            openSection.open(section, withTitleAt: nil)
            #expect(openSection.id == section)
        }
    }

    /// The page holds a title only where another section closes and may move it.
    @Test func holdsTheTitleWhenTheFormerSectionCloses() {
        let section = UUID()
        openSection.open(UUID(), withTitleAt: .top)
        openSection.open(section, withTitleAt: .center)
        #expect(openSection.heldTitle == nil)
        openSection.holdTitle()
        #expect(openSection.heldTitle == HeldTitle(section: section, place: .center))
    }

    /// A title goes back to where people have tapped it, although it stands elsewhere now.
    @Test func holdsTheTitleWherePeopleHaveTappedIt() {
        let section = UUID()
        openSection.open(section, withTitleAt: .center)
        openSection.open(section, withTitleAt: .top)
        openSection.holdTitle()
        #expect(openSection.heldTitle?.place == .center)
    }

    /// Nothing holds a title that nobody sees.
    @Test func leavesAnInvisibleTitleAlone() {
        openSection.open(UUID(), withTitleAt: .center)
        openSection.holdTitle()
        openSection.open(UUID(), withTitleAt: nil)
        openSection.holdTitle()
        #expect(openSection.heldTitle == nil)
    }
}
