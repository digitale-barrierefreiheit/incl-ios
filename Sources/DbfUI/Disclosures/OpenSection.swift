import Observation
import SwiftUI

/// The only section of an accordion that is open.
///
/// The accordion itself closes nothing, because an app may have taken the former section away. Each section
/// closes as soon as it hears of another one.
@MainActor
@Observable
final class OpenSection {
    /// What tells the section apart from the others, or nothing as long as none has opened.
    private(set) var id: UUID?

    /// The title that the page holds in its place, now that the former section has closed.
    ///
    /// There is nothing to hold if no section closes, or if nobody sees the title.
    private(set) var heldTitle: HeldTitle?

    /// The title of the section, as it stood when the section opened, or nothing if nobody saw it.
    @ObservationIgnored private var title: HeldTitle?

    /// Tells that a section is open now.
    ///
    /// - Parameters:
    ///   - section: What tells the section apart from the others.
    ///   - place: Where its title stands in the window, or nothing if nobody sees it.
    func open(_ section: UUID, withTitleAt place: UnitPoint?) {
        guard section != id else { return }
        id = section
        title = place.map { HeldTitle(section: section, place: $0) }
    }

    /// Lets the page hold the title of the section, because the former one has closed.
    func holdTitle() {
        heldTitle = title
    }
}
