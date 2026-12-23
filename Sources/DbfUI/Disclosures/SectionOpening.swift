import SwiftUI

/// Tells an accordion when one of its sections opens, unless several may be open.
struct SectionOpening: ViewModifier {
    /// Whether the section is open.
    @Binding var isOpen: Bool

    /// The only section that is open.
    @Environment(\.openSection) private var openSection

    /// What tells the section apart from the others.
    @State private var id = UUID()

    /// Watches the section at its title, whose place in the window the accordion needs to know.
    ///
    /// - Parameter content: The title of the section.
    /// - Returns: The title as it is.
    func body(content: Content) -> some View {
        content
            .id(id)
            .background {
                GeometryReader { title in
                    Color.clear.onChange(of: isOpen, initial: true) {
                        if isOpen { announceOpening(at: place(of: title)) }
                    }
                }
            }
    }

    /// Tells the accordion that the section has opened.
    ///
    /// - Parameter place: Where the title stands in the window, or nothing if nobody sees it.
    private func announceOpening(at place: UnitPoint?) {
        openSection?.wrappedValue.change(to: id, at: place) { isOpen = false }
    }

    /// Finds the place of the title in the window through which people see the page.
    ///
    /// - Parameter title: The title as it is laid out.
    /// - Returns: The place, or nothing if nobody sees the title or the page does not scroll.
    private func place(of title: GeometryProxy) -> UnitPoint? {
        title.bounds(of: .scrollView(axis: .vertical))
            .flatMap { UnitPoint(ofTitleWithHeight: title.size.height, in: $0) }
    }
}
