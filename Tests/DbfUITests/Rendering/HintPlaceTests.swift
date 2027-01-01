import CoreGraphics
import SwiftUI
import Testing

@testable import DbfUI

/// People see what the hint of a button is about, and the row of the buttons stays whole.
@MainActor
struct HintPlaceTests {
    /// Why nobody can use the button, in more words than fit into one line.
    private static let reason: LocalizedStringKey = "Überschriften sind immer fett und nie kursiv."

    /// The width in which the reason fits into one line, also between the margins of a notice.
    private static let roomOfLongLine: CGFloat = 600

    /// The room above a hint with these words, and the hint itself.
    private static let roomOfReason = DbfTokens.Sizes.space2 + Measured(HintText(reason)).size.height

    /// The height of a button without a hint.
    private static let heightOfButton = Measured(DbfToggleButton("Fett", isOn: .constant(true))).size.height

    /// A hint stands below the whole row, so that it does not push the buttons below each other.
    @Test func standsBelowTheRow() {
        expect(height(ofRowWith: nil, Self.reason), toBe: height(ofRowWith: nil, nil) + Self.roomOfReason)
    }

    /// The reason why nobody can start an action now stands below the whole row, too.
    @Test func standsBelowARowOfActions() {
        let row = DbfActions {
            DbfButton("Ja", disabledReason: Self.reason) {}
            DbfButton("Nein", variant: .secondary) {}
        }
        let button = Measured(DbfButton("Nein", variant: .secondary) {})
        expect(Measured(row).size.height, toBe: button.size.height + Self.roomOfReason)
    }

    /// The buttons of a notice stand in such a row, too.
    @Test func standsOnceInANotice() {
        let heights = [nil, Self.reason].map { reason in
            let notice = DbfNotice(.warning) {
                Text("Du löschst dein Konto.")
            } actions: {
                DbfButton("Konto löschen", disabledReason: reason) {}
            }
            return Measured(notice, within: Self.roomOfLongLine).size.height
        }
        let line = Measured(HintText(Self.reason), within: Self.roomOfLongLine).size.height
        expect(heights[1], toBe: heights[0] + DbfTokens.Sizes.space2 + line)
    }

    /// Buttons with the same hint share it.
    @Test func standsThereOnce() {
        expect(height(ofRowWith: Self.reason, Self.reason), toBe: height(ofRowWith: nil, Self.reason))
    }

    /// Buttons with different hints have one line for each of them.
    @Test func standsBelowOtherHints() {
        let different = height(ofRowWith: "Überschriften sind immer fett, nie kursiv.", Self.reason)
        expect(different, toBe: height(ofRowWith: nil, nil) + 2 * Self.roomOfReason)
    }

    /// A button outside of a row keeps its hint.
    @Test func standsBelowAButtonAlone() {
        let button = DbfToggleButton("Fett", isOn: .constant(true), hint: Self.reason)
        expect(Measured(button).size.height, toBe: Self.heightOfButton + Self.roomOfReason)
    }

    /// A button keeps its hint where the row does not find it, such as in another stack or in a sheet that a
    /// button of the row opens, also if a button in the row has the same one.
    @Test func staysWithAButtonThatTheRowDoesNotFind() {
        let row = DbfActions {
            DbfToggleButton("Fett", isOn: .constant(true), hint: Self.reason)
            VStack { DbfToggleButton("Kursiv", isOn: .constant(false), hint: Self.reason) }
        }
        let bothButtons = 2 * Self.heightOfButton + DbfTokens.Sizes.space4
        expect(Measured(row).size.height, toBe: bothButtons + 2 * Self.roomOfReason)
    }

    /// A hint that only VoiceOver reads takes no room.
    @Test func takesNoRoomIfHidden() {
        let button = DbfToggleButton("Fett", isOn: .constant(true), hint: Self.reason, isHintHidden: true)
        expect(Measured(DbfActions { button }).size.height, toBe: Self.heightOfButton)
    }

    /// Measures two buttons that fit beside each other.
    ///
    /// - Parameters:
    ///   - first: The hint of the first button.
    ///   - second: The hint of the second button.
    /// - Returns: The height of the buttons and of whatever stands below them.
    private func height(ofRowWith first: LocalizedStringKey?, _ second: LocalizedStringKey?) -> CGFloat {
        let row = DbfActions {
            DbfToggleButton("Fett", isOn: .constant(true), hint: first)
            DbfToggleButton("Kursiv", isOn: .constant(false), hint: second)
        }
        return Measured(row).size.height
    }

    /// Compares two heights, which the system rounds to pixels.
    ///
    /// - Parameters:
    ///   - height: The height.
    ///   - expected: What it should be.
    ///   - sourceLocation: The place in the test that compares them.
    private func expect(
        _ height: CGFloat,
        toBe expected: CGFloat,
        sourceLocation: SourceLocation = #_sourceLocation
    ) {
        #expect(abs(height - expected) < 1, sourceLocation: sourceLocation)
    }
}
