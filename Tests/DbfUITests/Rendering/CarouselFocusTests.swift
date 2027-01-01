import Observation
import SwiftUI
import Testing

@testable import DbfUI

/// People still see the card with the focus after they have turned their device.
@MainActor
@Suite(.timeLimit(.minutes(1)))
struct CarouselFocusTests {
    /// A card.
    private struct Card: Identifiable {
        /// What tells it apart from the others.
        let id: Int

        /// Its place on the page.
        let place = Place()

        /// What VoiceOver says about it.
        var name: String { "Termin \(id)" }
    }

    /// The screen of a device that lies on its side first.
    @Observable
    fileprivate final class Device {
        /// The width that three cards need side by side with their arrows, or a single one.
        var width: CGFloat = 1100
    }

    /// The third card comes to the front if it has the focus, and otherwise the first one stays there.
    ///
    /// - Parameters:
    ///   - count: The number of the cards. People see three of them first, and so perhaps all.
    ///   - mover: What has moved the focus to the third card, or nothing if the focus is elsewhere.
    /// - Throws: An error if the test ends too early, or if a card does not appear.
    @Test(arguments: [5, 3], [FocusMover.keyboard, .voiceOver, nil])
    func keepsTheCardWithTheFocus(count: Int, mover: FocusMover?) async throws {
        let device = Device()
        let cards = (0..<count).map { Card(id: $0) }
        let page = OpenPage(
            ScrollView { carousel(of: cards, on: device) },
            in: CGSize(width: device.width, height: 640)
        )
        try await page.waitUntilItRests(with: cards[2].place)
        try #require(try page.shows(cards[2].place))
        if let mover { try await page.focus(cards[2].place, with: mover) }
        device.width = 320
        try await page.waitUntilItRests(with: cards[2].place)
        let front = cards[mover == nil ? 0 : 2]
        #expect(abs(try page.frame(of: front.place).midX - 550) < 1)
    }

    /// Creates the carousel in the middle of the window.
    ///
    /// - Parameters:
    ///   - cards: The cards.
    ///   - device: The device that shows them.
    /// - Returns: The carousel.
    private func carousel(of cards: [Card], on device: Device) -> some View {
        Turning(device: device) {
            DbfCarousel("Termine", items: cards, description: \.name, aspectRatio: nil) { card in
                DbfCard("Termin") { Text("Wir treffen uns.") }.marked(as: card.place)
            }
        }
    }
}

/// Something that is as wide as a device, also after people have turned it.
private struct Turning<Content: View>: View {
    /// The device.
    let device: CarouselFocusTests.Device

    /// What the device shows.
    @ViewBuilder let content: Content

    /// The content in the middle of the window.
    var body: some View {
        content.frame(width: device.width).frame(maxWidth: .infinity)
    }
}
