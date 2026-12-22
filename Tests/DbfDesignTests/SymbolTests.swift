import Testing
import UIKit

@testable import DbfDesign

/// Every symbol can be drawn.
struct SymbolTests {
    /// A symbol is one of the system or a drawing of the design system.
    ///
    /// - Parameter icon: The symbol.
    @Test(arguments: DbfIcon.allCases)
    func hasADrawing(icon: DbfIcon) {
        let drawing = UIImage(named: icon.rawValue, in: .designSystem, with: nil)
        let symbol = icon.systemName.flatMap { UIImage(systemName: $0) }
        #expect(icon.systemName == nil ? drawing != nil : symbol != nil)
    }

    /// What people know from every app looks the same here.
    @Test func takesFamiliarSymbolsFromTheSystem() {
        #expect(DbfIcon.close.systemName == "xmark")
        #expect(DbfIcon.search.systemName == "magnifyingglass")
        #expect(DbfIcon.print.systemName == "printer")
    }

    /// What is special about the design system has a drawing of its own.
    @Test func drawsItsOwnMeanings() {
        let icons = [
            DbfIcon.statusError, .statusWarning, .statusInfo, .statusSuccess, .statusImportant, .captions,
        ]
        #expect(icons.allSatisfy { $0.systemName == nil })
    }

    /// The check mark of the controls is there, too.
    @Test func hasACheckMark() {
        #expect(UIImage(named: "check-mark", in: .designSystem, with: nil) != nil)
    }
}
