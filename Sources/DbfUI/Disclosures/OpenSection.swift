import SwiftUI

/// The only section of an accordion that is open.
struct OpenSection {
    /// What tells the section apart from the others, or nothing as long as people have opened none.
    private(set) var id: UUID?

    /// The place in the window at which the page holds the title of the section, while the former one closes.
    ///
    /// There is nothing to hold if no section closes, or if nobody sees the title.
    private(set) var heldPlace: UnitPoint?

    /// Closes the section.
    private var close: () -> Void = {}

    /// Closes the section, because another one has opened.
    ///
    /// - Parameters:
    ///   - section: What tells the other section apart. If it is the same one, it stays open.
    ///   - place: Where the title of the other section stands in the window, or nothing if nobody sees it.
    ///   - close: Closes the other section when its turn has come.
    mutating func change(to section: UUID, at place: UnitPoint?, close: @escaping () -> Void) {
        guard section != id else { return }
        self.close()
        heldPlace = id == nil ? nil : place
        id = section
        self.close = close
    }
}

/// What a section learns from its accordion.
extension EnvironmentValues {
    /// The only section that is open, or nothing where several may be.
    @Entry var openSection: Binding<OpenSection>? = nil
}
