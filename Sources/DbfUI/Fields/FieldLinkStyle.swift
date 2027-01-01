import SwiftUI

/// Draws a link to a page of its own as a field, because people give their answer there.
struct FieldLinkStyle: ButtonStyle {
    /// Whether the answer is wrong.
    let hasError: Bool

    /// Whether the app lets people use the field.
    let isAvailable: Bool

    /// Draws the field.
    ///
    /// - Parameter configuration: What stands in the field, and whether somebody presses it.
    /// - Returns: The field.
    func makeBody(configuration: Configuration) -> some View {
        FieldLinkFace(configuration: configuration, hasError: hasError, isAvailable: isAvailable)
    }
}

/// What people see of such a field, in each of its states.
private struct FieldLinkFace: View {
    /// What stands in the field, and whether somebody presses it.
    let configuration: ButtonStyleConfiguration

    /// Whether the answer is wrong.
    let hasError: Bool

    /// Whether the app lets people use the field.
    let isAvailable: Bool

    /// Whether a pointer rests on the field.
    @State private var isUnderPointer = false

    /// Whether the link leads somewhere.
    ///
    /// The system disables it if there is no navigation around it.
    @Environment(\.isEnabled) private var isEnabled

    /// The answer in its frame.
    var body: some View {
        configuration.label
            .modifier(FieldMargins())
            .modifier(FieldFrame(hasError: hasError, isTouched: isUnderPointer || configuration.isPressed))
            .contentShape(Rectangle())
            .onHover { isUnderPointer = $0 }
            .warnsDevelopers(about: Misuse.found([.noNavigation: isAvailable && !isEnabled]))
    }
}
