import SwiftUI

/// What people see of a toggle button or a segment, in each of its states.
struct ChoiceFace: View {
    /// The words of the control.
    let label: ButtonStyleConfiguration.Label

    /// How the control looks.
    let style: ChoiceButtonStyle

    /// Whether a finger or a pointer is on the control.
    let isTouched: Bool

    /// Whether people can use the control.
    @Environment(\.isEnabled) private var isEnabled

    /// How people look at the colors.
    @Environment(\.appearance) private var appearance

    /// How much room a line leaves for words.
    @Environment(\.lineRoom) private var lineRoom

    /// How large the person reads.
    @TextScale private var textScale: CGFloat

    /// The room above and below the words.
    @ScaledMetric(relativeTo: .body) private var verticalMargin = DbfTokens.Sizes.space2

    /// The words on their surface.
    ///
    /// When the control switches, only its colors fade. Nothing in it slides.
    var body: some View {
        HStack(spacing: composition.gap * textScale) {
            if composition.hasRoomForCheckMark { checkMark }
            label
        }
        .dbfTextStyle(.button)
        .multilineTextAlignment(
            composition.hasRoomForCheckMark || composition.fillsLine ? .leading : .center
        )
        .padding(.horizontal, composition.margin * textScale)
        .padding(.vertical, verticalMargin)
        .frame(
            maxWidth: isInRow || composition.fillsLine ? .infinity : nil,
            maxHeight: isInRow ? .infinity : nil,
            alignment: composition.fillsLine ? .leading : .center
        )
        .animation(nil, value: style.isOn)
        .modifier(surface)
    }

    /// The check mark in its room, which stays empty while the control is off.
    private var checkMark: some View {
        CheckMark(square: composition.checkMarkSquare)
            .frame(width: checkMarkRoom, height: checkMarkRoom)
            .opacity(style.isOn ? 1 : 0)
    }

    /// The width and the height of the room in which the check mark stands.
    private var checkMarkRoom: CGFloat {
        composition.checkMarkRoom * textScale
    }

    /// The state in this moment.
    private var state: ChoiceState {
        ChoiceState(
            isOn: style.isOn,
            isEnabled: isEnabled,
            isTouched: isTouched,
            hasMoreContrast: appearance.hasMoreContrast
        )
    }

    /// The surface below the words.
    private var surface: ControlSurface {
        ControlSurface(
            palette: state.palette,
            shape: RoundedEnds(style.place.roundedEnds),
            smallestSize: style.place.smallestSize
        )
    }

    /// How the check mark and the words stand beside each other now.
    private var composition: ChoiceComposition {
        ChoiceComposition(
            words: style.words,
            isOn: style.isOn,
            arrangement: style.place.arrangement,
            room: lineRoom
        )
    }

    /// Whether the control shares its line with others, all equally high.
    private var isInRow: Bool {
        style.place.arrangement == .row
    }
}
