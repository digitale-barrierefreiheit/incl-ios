import SwiftUI

/// The title of a section, which tells its accordion when the section opens.
///
/// The section closes as soon as another one opens, unless several may be open.
struct SectionTitle<Title: View>: View {
    /// Whether the section is open.
    @Binding var isOpen: Bool

    /// The title, which opens the section and closes it again.
    @ViewBuilder let title: (Binding<Bool>) -> Title

    /// The only section that is open, or nothing where several may be.
    @Environment(\.openSection) private var openSection

    /// What tells the section apart from the others.
    @State private var id = UUID()

    /// Where the title stands in the window, or nothing if nobody sees it.
    @State private var place: UnitPoint?

    /// The title as it is.
    ///
    /// Whoever taps it is heard at once. An app that remembers only one open section closes the former one in
    /// the same moment, and the title would already stand elsewhere.
    var body: some View {
        title($isOpen.afterChange(tellOpening))
            .id(id)
            .onGeometryChange(for: UnitPoint?.self) {
                UnitPoint(of: $0)
            } action: {
                place = $0
            }
            .onChange(of: isOpen, initial: true) { tellOpening() }
            .onChange(of: openSection?.id) { former, _ in makeRoom(after: former) }
    }

    /// Tells the accordion that the section is open.
    private func tellOpening() {
        if isOpen { openSection?.open(id, withTitleAt: place) }
    }

    /// Closes the section, because another one is open, and lets the page hold the title of that one.
    ///
    /// - Parameter former: The section that was open before.
    private func makeRoom(after former: UUID?) {
        guard let openSection, openSection.id != id, isOpen || former == id else { return }
        if isOpen { isOpen = false }
        openSection.holdTitle()
    }
}
