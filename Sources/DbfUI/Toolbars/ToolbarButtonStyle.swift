import SwiftUI

/// Draws a button in a toolbar.
struct ToolbarButtonStyle: ButtonStyle {
    /// What stands on the button.
    let words: ChoiceWords

    /// The ends of the button that are round where it touches no other one.
    let roundedEnds: Edge.Set

    /// What the button is and what happens to it.
    let state: ToolbarButtonState

    /// Draws the button.
    ///
    /// - Parameter configuration: The words of the button, and whether somebody presses it.
    /// - Returns: The button.
    func makeBody(configuration: Configuration) -> some View {
        ToolbarButtonFace(configuration: configuration, style: self)
    }
}

/// What people see of a button in a toolbar.
private struct ToolbarButtonFace: View {
    /// The words of the button, and whether somebody presses it.
    let configuration: ButtonStyleConfiguration

    /// How the button looks.
    let style: ToolbarButtonStyle

    /// Whether people want as little motion as possible.
    @Environment(\.accessibilityReduceMotion) private var isMotionReduced

    /// The words on their surface, which is as high as those beside it.
    ///
    /// In a block it also fills its place, and the words of all rows begin below each other. A pressed button
    /// sinks a little, unless it starts no action or belongs to a block.
    var body: some View {
        WordsBehindCheckMark(composition: composition) {
            configuration.label.withoutLinks(in: state.palette.words)
        }
        .dbfTextStyle(.button)
        .multilineTextAlignment(toolbar.isInBlocks || toolbar.hidesLines ? .leading : .center)
        .padding(.leading, margin + shift)
        .padding(.trailing, margin - shift)
        .padding(.vertical, toolbar.roomAboveWords)
        .frame(
            maxWidth: toolbar.isInBlocks ? .infinity : nil,
            maxHeight: .infinity,
            alignment: toolbar.isInBlocks && !style.words.isSymbolAlone ? .leading : .center
        )
        .animation(nil, value: state.isOn)
        .modifier(surface)
        .offset(y: sinks ? 1 : 0)
    }

    /// How the toolbar around the button looks.
    private var toolbar: ToolbarStyle { style.state.toolbar }

    /// What the button is and what happens to it, also below a finger.
    private var state: ToolbarButtonState {
        var touched = style.state
        touched.isTouched = touched.isAvailable && (touched.isTouched || configuration.isPressed)
        return touched
    }

    /// Whether the button gives way to a finger.
    private var sinks: Bool {
        state.isAvailable && state.isOn == nil && configuration.isPressed && !toolbar.isInBlocks
            && !isMotionReduced
    }

    /// The surface below the words.
    private var surface: ControlSurface<RoundedEnds> {
        ControlSurface(
            palette: state.palette,
            shape: RoundedEnds(toolbar.isInBlocks ? [] : style.roundedEnds),
            smallestSize: toolbar.smallestSize
        )
    }

    /// How the check mark and the words stand beside each other now.
    private var composition: ChoiceComposition {
        ChoiceComposition(
            words: style.words,
            isOn: state.isOn == true,
            hasMoreContrast: toolbar.hasMoreContrast,
            arrangement: .toolbar,
            room: toolbar.room
        )
    }

    /// The room beside the words.
    ///
    /// A symbol alone has as much of it there as above and below.
    private var margin: CGFloat {
        style.words.isSymbolAlone ? toolbar.roomAboveWords : composition.margin * toolbar.scale
    }

    /// How far a symbol alone moves toward the end of the button.
    private var shift: CGFloat {
        style.words.isSymbolAlone ? toolbar.shift(ofSymbolBetween: style.roundedEnds) : 0
    }
}
