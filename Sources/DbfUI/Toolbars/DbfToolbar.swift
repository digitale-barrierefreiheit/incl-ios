import SwiftUI

/// At least three buttons that all act on the same content, such as the text in an editor or an open message.
///
/// It stands right above this content, on the background of a page, and is as wide as it.
///
/// ```swift
/// DbfToolbar("Text gestalten") {
///     DbfToolbarGroup {
///         DbfToggleButton("Überschrift", icon: .heading, isOn: $model.isHeading)
///         DbfToggleButton("Fett", icon: .bold, isOn: $model.isBold)
///     }
///     DbfToolbarGroup {
///         DbfToolbarButton("Verlinken", icon: .link) { model.addLink() }
///     }
/// }
/// ```
///
/// Actions for a whole page belong into the bar of the system, which SwiftUI draws with its own modifier
/// `toolbar`.
public struct DbfToolbar<Content: View>: View {
    /// What the buttons do, or what they act on.
    private let label: LocalizedStringKey

    /// The form of the toolbar.
    private let look: DbfToolbarLook

    /// What the buttons show.
    private let labels: DbfToolbarLabels

    /// What an action has changed.
    @Binding private var status: String?

    /// The groups of buttons.
    private let content: Content

    /// How much room a line leaves for words.
    @Environment(\.lineRoom) private var lineRoom

    /// How people look at the colors.
    @Environment(\.appearance) private var appearance

    /// How large the person reads.
    @TextScale private var textScale: CGFloat

    /// How wide the toolbar is.
    @State private var width = CGFloat.infinity

    /// Creates a toolbar.
    ///
    /// - Parameters:
    ///   - label: What the buttons do, or what they act on, such as „Text gestalten“. VoiceOver reads it.
    ///   - look: The form of the toolbar.
    ///   - labels: What the buttons show.
    ///   - status: A sentence about what an action has changed that people see in the content, such as after
    ///     they have undone something. VoiceOver reads it, and the toolbar then sets it back to `nil`.
    ///   - content: The groups, each a ``DbfToolbarGroup``, and at last a ``DbfSegmentedButton`` if the
    ///     toolbar needs one.
    public init(
        _ label: LocalizedStringKey,
        look: DbfToolbarLook = .separate,
        labels: DbfToolbarLabels = .both,
        status: Binding<String?> = .constant(nil),
        @ViewBuilder content: () -> Content
    ) {
        self.label = label
        self.look = look
        self.labels = labels
        _status = status
        self.content = content()
    }

    /// The groups on the surface of the toolbar, which lets nothing shine through.
    public var body: some View {
        ToolbarRows(
            gap: style.groupGap,
            rowGap: style.rowGap,
            fillsRows: style.isInBlocks && style.isNarrow
        ) {
            content
        }
        .padding(style.margin)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.dbf(style.surface))
        .overlay { frame }
        .onGeometryChange(for: CGFloat.self, of: \.size.width) { width = $0 }
        .environment(\.toolbar, style)
        .takingNeededHeight()
        .accessibilityElement(children: .contain)
        .accessibilityLabel(label)
        .announcesOnce($status)
    }

    /// The line around the toolbar, if it has one.
    @ViewBuilder private var frame: some View {
        if style.line > 0 {
            Rectangle().strokeBorder(.dbf(.borderControl), lineWidth: style.line)
        }
    }

    /// How the toolbar looks here.
    private var style: ToolbarStyle {
        ToolbarStyle(
            look: look,
            labels: labels,
            room: lineRoom,
            textScale: textScale,
            hasMoreContrast: appearance.hasMoreContrast,
            width: width
        )
    }
}
