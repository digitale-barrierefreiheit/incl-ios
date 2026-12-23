import SwiftUI

/// A part of a longer form, with a heading over its fields.
///
/// ```swift
/// DbfForm {
///     DbfFormSection("Anschrift (Pflichtangaben)") {
///         DbfTextField("Straße und Hausnummer", text: $model.street)
///         DbfTextField("Ort", text: $model.town)
///     }
/// }
/// ```
///
/// VoiceOver reads the heading before the first field, also when people jump from field to field.
public struct DbfFormSection<Content: View>: View {
    /// What the fields have in common, and whether people have to fill them in.
    private let title: LocalizedStringKey

    /// The fields.
    private let content: Content

    /// The room between the heading and the first field.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space6

    /// Creates a section.
    ///
    /// - Parameters:
    ///   - title: What the fields have in common, and whether people have to fill them in.
    ///   - content: The fields in the order in which people fill them in.
    public init(_ title: LocalizedStringKey, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }

    /// The heading and the fields below it.
    public var body: some View {
        VStack(alignment: .leading, spacing: gap) {
            heading
            FormColumn { content }
        }
        .accessibilityElement(children: .contain)
        .accessibilityLabel(title)
        .containerValue(\.formPart, .section)
    }

    /// The heading, as large as one of the third level.
    ///
    /// The section does not know its place in the outline of the page, so it names no level to VoiceOver.
    private var heading: some View {
        Text(title)
            .dbfTextStyle(.heading3)
            .foregroundStyle(.dbf(.heading))
            .takingNeededHeight()
            .accessibilityAddTraits(.isHeader)
    }
}
