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

    /// How the toolbar around a segment looks.
    @Environment(\.toolbar) private var toolbar

    /// How large the person reads.
    @TextScale private var textScale: CGFloat

    /// The room above and below the words.
    @ScaledMetric(relativeTo: .body) private var verticalMargin = DbfTokens.Sizes.space2

    /// The words on their surface.
    ///
    /// When the control switches, only its colors fade. Nothing in it slides.
    var body: some View {
        WordsBehindCheckMark(composition: composition) { label.withoutLinks(in: palette.words) }
            .dbfTextStyle(.button)
            .multilineTextAlignment(
                composition.hasRoomForCheckMark || composition.fillsLine ? .leading : .center
            )
            .padding(.horizontal, composition.margin * textScale)
            .padding(.vertical, toolbar?.roomAboveWords ?? verticalMargin)
            .frame(
                maxWidth: isInRow || composition.fillsLine ? .infinity : nil,
                maxHeight: isInRow ? .infinity : nil,
                alignment: composition.fillsLine ? .leading : .center
            )
            .animation(nil, value: style.isOn)
            .modifier(surface)
    }

    /// The colors in this moment.
    ///
    /// In a toolbar, a segment lies on the color of the page like the buttons beside it.
    private var palette: Palette {
        var colors = ChoiceState(
            isOn: style.isOn,
            isEnabled: isEnabled,
            isTouched: isTouched,
            hasMoreContrast: appearance.hasMoreContrast
        ).palette
        if toolbar != nil { colors.ground = Paint(.background) }
        return colors
    }

    /// The surface below the words.
    private var surface: ControlSurface<RoundedEnds> {
        ControlSurface(
            palette: palette,
            shape: RoundedEnds(style.place.roundedEnds),
            smallestSize: style.place.smallestSize
        )
    }

    /// How the check mark and the words stand beside each other now.
    private var composition: ChoiceComposition {
        ChoiceComposition(
            words: style.words,
            isOn: style.isOn,
            hasMoreContrast: appearance.hasMoreContrast,
            arrangement: style.place.arrangement,
            room: lineRoom
        )
    }

    /// Whether the control shares its line with others, all equally high.
    private var isInRow: Bool {
        style.place.arrangement == .row
    }
}
