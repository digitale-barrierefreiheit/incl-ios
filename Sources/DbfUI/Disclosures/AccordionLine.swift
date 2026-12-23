import SwiftUI

/// A line above, between or below the sections of an accordion.
struct AccordionLine: View {
    /// Whether people have asked their device for more contrast.
    @Environment(\.colorSchemeContrast) private var contrast

    /// The line.
    var body: some View {
        Separator(color: contrast.accordionLine)
    }
}

/// The colors of the lines.
extension ColorSchemeContrast {
    /// The color of a line in an accordion.
    ///
    /// Whoever has asked for more contrast sees it as clearly as the frame of a text field.
    var accordionLine: DbfColorRole {
        self == .increased ? .borderControl : .border
    }
}
