import SwiftUI

/// Draws a toggle of the system as a checkbox: a box, and the words beside it.
struct CheckboxStyle: ToggleStyle {
    /// Draws the checkbox.
    ///
    /// - Parameter configuration: The words of the toggle, and whether it is on.
    /// - Returns: The checkbox.
    func makeBody(configuration: Configuration) -> some View {
        ActionButton {
            configuration.isOn.toggle()
        } label: {
            configuration.label
        }
        .buttonStyle(CheckboxButtonStyle(isOn: configuration.isOn))
    }
}

/// Draws a button as a checkbox.
private struct CheckboxButtonStyle: ButtonStyle {
    /// Whether the checkbox is on.
    let isOn: Bool

    /// Draws the checkbox.
    ///
    /// - Parameter configuration: The words of the checkbox, and whether somebody presses it.
    /// - Returns: The checkbox.
    func makeBody(configuration: Configuration) -> some View {
        CheckboxFace(configuration: configuration, isOn: isOn)
    }
}

/// What people see of a checkbox, in each of its states.
private struct CheckboxFace: View {
    /// The words of the checkbox, and whether somebody presses it.
    let configuration: ButtonStyleConfiguration

    /// Whether the checkbox is on.
    let isOn: Bool

    /// Whether people can use the checkbox.
    @Environment(\.isEnabled) private var isEnabled

    /// How people look at the colors.
    @Environment(\.appearance) private var appearance

    /// Whether a pointer rests on the checkbox.
    @State private var isUnderPointer = false

    /// The room between the box and the words.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space3

    /// The room above and below the words.
    @ScaledMetric(relativeTo: .body) private var verticalMargin = DbfTokens.Sizes.space2

    /// The box beside the first line of the words.
    ///
    /// A finger may touch both.
    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: gap) {
            CheckboxBox(isOn: isOn, palette: state.palette)
            configuration.label
                .dbfTextStyle(.body)
                .multilineTextAlignment(.leading)
                .foregroundStyle(.dbf(state.words))
        }
        .padding(.vertical, verticalMargin)
        .frame(minHeight: DbfTokens.Sizes.targetIos)
        .contentShape(Rectangle())
        .onHover { isUnderPointer = $0 }
        .fadingColors(with: state)
    }

    /// The state in this moment.
    private var state: CheckboxState {
        CheckboxState(
            isOn: isOn,
            isEnabled: isEnabled,
            isTouched: isUnderPointer || configuration.isPressed,
            hasMoreContrast: appearance.hasMoreContrast
        )
    }
}

/// The box of a checkbox.
private struct CheckboxBox: View {
    /// Where the line of the words runs, from the top, so that the box stands in the middle of their
    /// capitals.
    nonisolated private static let baseline: CGFloat = 0.77

    /// Whether the box shows a check mark.
    let isOn: Bool

    /// The colors of the box.
    let palette: ControlPalette

    /// The width and the height.
    @ScaledMetric(relativeTo: .body) private var size = DbfTokens.Sizes.controlChoice

    /// The box with sharp corners.
    ///
    /// Its frame grows outward, because the check mark stands close inside it.
    var body: some View {
        CheckMark()
            .foregroundStyle(palette.words)
            .opacity(isOn ? 1 : 0)
            .frame(width: size, height: size)
            .background(palette.fill, in: Rectangle())
            .overlay {
                Rectangle()
                    .inset(by: DbfTokens.Sizes.borderControl - palette.frameWidth)
                    .strokeBorder(palette.frame, lineWidth: palette.frameWidth)
            }
            .alignmentGuide(.firstTextBaseline) { $0.height * Self.baseline }
    }
}
