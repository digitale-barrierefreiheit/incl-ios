import SwiftUI
import Testing

@testable import DbfUI

/// The lines of an accordion are as clear as people need them.
struct AccordionLineTests {
    /// Whoever asks for more contrast sees them as clearly as the frame of a text field.
    @Test func becomesClearerWithMoreContrast() {
        #expect(ColorSchemeContrast.standard.accordionLine == .border)
        #expect(ColorSchemeContrast.increased.accordionLine == .borderControl)
    }
}
