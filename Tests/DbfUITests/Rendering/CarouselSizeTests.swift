import SwiftUI
import Testing

@testable import DbfUI

/// People see each picture and each card as a whole, and hit everything that leads on.
@MainActor
@Suite(.timeLimit(.minutes(1)))
struct CarouselSizeTests {
    /// Something that people look at.
    private struct Item: Identifiable {
        /// Its place in the carousel.
        let id: Int

        /// Its place on the page.
        let place = Place()

        /// What VoiceOver says about it.
        var description: String { "Foto \(id)" }
    }

    /// The items of a carousel.
    private let items = (0..<5).map { Item(id: $0) }

    /// Creates a carousel of pictures, or of cards whose texts get longer and longer.
    ///
    /// - Parameters:
    ///   - format: The width of the pictures divided by their height, or nothing for cards.
    ///   - showsWords: Whether both buttons show words.
    /// - Returns: The carousel.
    private func carousel(format: CGFloat? = 16 / 9, showsWords: Bool = false) -> some View {
        DbfCarousel(
            "Fotos",
            items: items,
            description: \.description,
            showsWords: showsWords,
            aspectRatio: format
        ) { item in
            if format == nil {
                DbfCard("Termin") { Text(String(repeating: "Wir treffen uns. ", count: item.id + 1)) }
                    .marked(as: item.place)
            } else {
                DbfCarouselItem { Color.blue.marked(as: item.place) }
            }
        }
    }

    /// A picture fills the width in its format, and the next one waits behind the edge.
    ///
    /// - Throws: An error if the test ends too early, or if the pictures do not appear.
    @Test func showsOnePictureAtATime() async throws {
        let page = OpenPage(carousel())
        try await page.waitUntilItRests(with: items[0].place)
        let (first, second) = (try page.frame(of: items[0].place), try page.frame(of: items[1].place))
        for picture in [first, second] {
            #expect(abs(picture.width - 320) < 1)
            #expect(abs(picture.height - 180) < 1)
        }
        #expect(second.minX > 320)
    }

    /// With words on the buttons, the beginning of the next picture shows at the edge.
    ///
    /// - Throws: An error if the test ends too early, or if the pictures do not appear.
    @Test func showsTheBeginningOfTheNextPicture() async throws {
        let page = OpenPage(carousel(showsWords: true))
        try await page.waitUntilItRests(with: items[0].place)
        let (first, second) = (try page.frame(of: items[0].place), try page.frame(of: items[1].place))
        #expect(abs(first.width - 0.88 * 320) < 1)
        #expect(abs(second.minX - 0.9 * 320) < 1)
    }

    /// In the low window of a phone that lies on its side, people still see a picture as a whole.
    ///
    /// - Throws: An error if the test ends too early, or if the pictures do not appear.
    @Test func staysLowerThanTheWindow() async throws {
        let page = OpenPage(carousel(), in: CGSize(width: 640, height: 320))
        try await page.waitUntilItRests(with: items[0].place)
        let first = try page.frame(of: items[0].place)
        #expect(abs(first.height - 0.7 * 320) < 1)
        #expect(abs(first.width - 0.7 * 320 * 16 / 9) < 1)
    }

    /// Cards are all as high as the one with the longest text, so that nothing below them ever moves.
    ///
    /// - Throws: An error if the test ends too early, or if the cards do not appear.
    @Test func makesCardsEquallyHigh() async throws {
        let page = OpenPage(ScrollView { carousel(format: nil) })
        try await page.waitUntilItRests(with: items[0].place)
        let heights = try items.map { try page.frame(of: $0.place).height }
        #expect(heights.allSatisfy { abs($0 - heights[4]) < 1 })
        #expect(heights[0] > 100)
    }

    /// Nothing leads to pictures that an app is still loading.
    @Test func hidesArrowsWithoutPictures() {
        let empty = DbfCarousel("Fotos", items: items, description: \.description) { _ in EmptyView() }
        #expect(Measured(empty).size.height < DbfTokens.Sizes.targetIos)
    }

    /// A finger hits an arrow, also at its edge.
    @Test func hasArrowsForAFinger() {
        let way = CarouselWay(label: "Nächstes Foto", direction: .forward, isOpen: true, number: "") {}
        let size = Measured(ArrowButton(way: way, side: 48)).size
        #expect(abs(size.width - 48) < 1)
        #expect(abs(size.height - 48) < 1)
    }

    /// Creates both buttons with words.
    ///
    /// - Parameter number: The number that stands beside them, of 13 slides.
    /// - Returns: The buttons and the number.
    private func buttons(at number: String) -> some View {
        let ways = [DbfButtonDirection.backward, .forward].map { direction in
            CarouselWay(
                label: direction == .backward ? "Vorige Folie" : "Nächste Folie",
                direction: direction,
                isOpen: true,
                number: number
            ) {}
        }
        return ButtonsAndNumber(
            back: ways[0],
            forward: ways[1],
            number: number,
            longestNumber: "Folie 13 von 13"
        ) { _ in .ignored }
    }

    /// Both buttons with words stand side by side on most phones, and below each other with large text.
    @Test func keepsWordsOnButtonsWhole() {
        #expect(Measured(buttons(at: "Folie 7 von 13"), within: 320).size.height < 100)
        let largest = buttons(at: "Folie 7 von 13")
            .takingNeededHeight()
            .frame(width: 320)
            .dynamicTypeSize(.accessibility5)
        #expect(SeenWords(in: largest, pixelsPerPoint: 3).areWhole)
    }

    /// The number does not leave its place when it gets another digit, so that nothing below it moves.
    @Test func keepsTheNumberInItsPlace() {
        let heights = stride(from: 400, through: 520, by: 2).map { width in
            ["Folie 9 von 13", "Folie 10 von 13"].map { number in
                Measured(buttons(at: number), within: width).size.height
            }
        }
        #expect(heights.allSatisfy { $0[0] == $0[1] })
        #expect(Set(heights.map { $0[0] }).count > 1)
    }
}
