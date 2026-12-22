import SwiftUI

/// Sets the parts of a form below each other, in the width of a line that is easy to read.
///
/// The page can scroll to each field by its `id(_:)`, also to those in a section.
struct FormColumn<Content: View>: View {
    /// The parts.
    @ViewBuilder let content: Content

    /// How large the person reads.
    @TextScale private var textScale: CGFloat

    /// The parts with the room between them.
    var body: some View {
        Group(subviews: content) { parts in
            let rooms = FormPart.rooms(above: parts.map(\.containerValues.formPart))
            VStack(alignment: .leading, spacing: 0) {
                ForEach(Array(zip(parts, rooms)), id: \.0.id) { part, room in
                    ScrollTarget(part: part).padding(.top, room * textScale)
                }
            }
        }
        .dbfReadingWidth()
    }
}

/// A part of a form that the page finds when it scrolls.
///
/// SwiftUI looks for an `id(_:)` only directly inside of a scroll target layout, and ignores such a layout in
/// another one. So every field has a layout of its own, and a section leaves this to its fields.
private struct ScrollTarget: View {
    /// The part.
    let part: Subview

    /// The part as it is.
    var body: some View {
        if part.containerValues.formPart == .section {
            part
        } else {
            VStack { part }.scrollTargetLayout()
        }
    }
}
