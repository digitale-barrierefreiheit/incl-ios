import SwiftUI

/// Both buttons of a carousel with their names, and beside them the number of the picture that people see.
struct ButtonsAndNumber: View {
    /// The way back.
    let back: CarouselWay

    /// The way on.
    let forward: CarouselWay

    /// The number, such as „Folie 7 von 13“.
    let number: String

    /// The number that takes the most room, such as „Folie 13 von 13“.
    let longestNumber: String

    /// Follows a key of a keyboard while the number has the focus, and tells whether it leads anywhere.
    let follow: (KeyPress) -> KeyPress.Result

    /// The room between the buttons and the number beside them.
    @ScaledMetric(relativeTo: .body) private var numberGap = DbfTokens.Sizes.space4

    /// The room between both buttons, and between two lines.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space2

    /// As much side by side as has room, if need be with less room beside the words of the buttons.
    ///
    /// The number changes at once, while the list still glides.
    var body: some View {
        ViewThatFits(in: .horizontal) {
            HStack(spacing: numberGap) {
                buttons(in: HStackLayout(spacing: gap))
                numberText
            }
            VStack(alignment: .leading, spacing: gap) {
                buttons(in: HStackLayout(spacing: gap))
                numberText
            }
            VStack(alignment: .leading, spacing: gap) {
                buttons(in: HStackLayout(spacing: gap), areTight: true)
                numberText
            }
            VStack(alignment: .leading, spacing: gap) {
                buttons(in: VStackLayout(alignment: .leading, spacing: gap))
                numberText
            }
        }
        .animation(nil, value: number)
    }

    /// The number, which keeps the room of the longest one.
    ///
    /// Otherwise it could leave its place beside the buttons from „9“ to „10“, and everything below the
    /// carousel would move. Digits are all equally wide.
    private var numberText: some View {
        ZStack(alignment: .topLeading) {
            Text(number)
            Text(longestNumber).hidden()
        }
        .monospacedDigit()
        .dbfTextStyle(.body)
        .hearsCarouselKeys(follow)
    }

    /// Arranges both buttons.
    ///
    /// - Parameters:
    ///   - layout: How they stand to each other.
    ///   - areTight: Whether their words stand closer to the frame.
    /// - Returns: The buttons.
    private func buttons(in layout: some Layout, areTight: Bool = false) -> some View {
        layout {
            button(for: back, isTight: areTight)
            button(for: forward, isTight: areTight)
        }
    }

    /// Creates a button that leads one item back or on.
    ///
    /// - Parameters:
    ///   - way: Where it leads.
    ///   - isTight: Whether its words stand closer to the frame.
    /// - Returns: The button.
    private func button(for way: CarouselWay, isTight: Bool) -> some View {
        Button(way.label, action: way.takeStep)
            .buttonStyle(
                DbfButtonStyle(
                    variant: .secondary,
                    direction: way.direction,
                    isAvailable: way.isOpen,
                    isTight: isTight
                )
            )
            .accessibilityState(of: way)
    }
}
