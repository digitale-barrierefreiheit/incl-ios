import SwiftUI

/// The parts of a form, one below the other on the background of a page.
///
/// ```swift
/// ScrollView {
///     DbfForm {
///         DbfErrorSummary(…)
///         DbfTextField("E-Mail-Adresse", text: $model.email, error: model.errors[.email])
///             .focused($focusedField, equals: .email)
///             .id(Field.email)
///         DbfButton("Anmeldung absenden") { model.send() }
///     }
/// }
/// .scrollPosition($position)
/// ```
///
/// Groups stand further apart than fields, and sections further than groups. The page can scroll to every
/// field that has an `id(_:)`.
public struct DbfForm<Content: View>: View {
    /// The parts.
    private let content: Content

    /// Creates a form.
    ///
    /// - Parameter content: The fields in the order in which people fill them in, alone or in
    ///   ``DbfFormSection``s, and the buttons at the end.
    public init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    /// The parts with the room between them.
    public var body: some View {
        FormColumn { content }
    }
}
