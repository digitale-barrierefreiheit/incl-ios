import SwiftUI

/// Buttons in a ``DbfToolbar`` that belong together.
///
/// They stay side by side as long as a row has room for them. Either all of them start an action
/// (``DbfToolbarButton``) or all of them stay on (``DbfToggleButton``). What deletes something stands in the
/// last group by itself.
public struct DbfToolbarGroup<Content: View>: View {
    /// The buttons.
    private let content: Content

    /// How the toolbar around the group looks.
    @Environment(\.toolbar) private var toolbar

    /// Groups buttons.
    ///
    /// - Parameter content: The buttons.
    public init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    /// The buttons, of which each knows the one before.
    public var body: some View {
        Group(subviews: content) { buttons in
            ToolbarRows(gap: style.buttonGap, rowGap: style.buttonGap, fillsRows: style.isInBlocks) {
                ForEach(buttons) { button in
                    let before = buttons.prefix { $0.id != button.id }.last
                    button.modifier(
                        ToolbarNeighbor(
                            button: button.containerValues.toolbarButton,
                            before: before?.containerValues.toolbarButton
                        )
                    )
                }
            }
        }
    }

    /// How the group looks, which outside of a toolbar stands by itself.
    private var style: ToolbarStyle {
        toolbar ?? ToolbarStyle()
    }
}

/// Sets a button in a toolbar apart from its neighbors.
private struct ToolbarNeighbor: ViewModifier {
    /// What the button is and what happens to it.
    let button: ToolbarButtonState?

    /// The button before it.
    let before: ToolbarButtonState?

    /// Draws a line between two that are on, and lifts the one that people use above the others.
    ///
    /// - Parameter content: The button.
    /// - Returns: The button in its layer.
    func body(content: Content) -> some View {
        content
            .overlay {
                if let button, button.isParted(from: before) {
                    PartingLine(color: button.palette.words, isAround: button.toolbar.isNarrow)
                }
            }
            .zIndex(button?.layer ?? 0)
    }
}

/// Parts a button of a block from the one before it.
///
/// It runs beside the line that both share, whose color hardly shows between two filled buttons.
private struct PartingLine: View {
    /// The color of the words on both buttons.
    let color: DbfColorRole

    /// Whether the line runs around the whole button, because it mostly stands below the other one.
    let isAround: Bool

    /// The line, through which people press the button.
    var body: some View {
        let width = DbfTokens.Sizes.borderControl
        Group {
            if isAround {
                Rectangle().strokeBorder(.dbf(color), lineWidth: width)
            } else {
                Rectangle()
                    .fill(.dbf(color))
                    .frame(width: width)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .padding(width)
        .allowsHitTesting(false)
    }
}
