import Observation
import SwiftUI
import Testing

@testable import DbfUI

/// A band and its ring reach up to the edge of the window, also beside the camera of a phone that lies on its
/// side.
@MainActor
@Suite(.timeLimit(.minutes(1)))
struct BandPlaceTests {
    /// What a band finds out about its place.
    @MainActor
    @Observable
    final class Measures {
        /// How far the band reaches.
        var extent = BandExtent()
    }

    /// The width beside the camera.
    private static let widthBesideCamera: CGFloat = 62

    /// A band knows how far it goes on beside the page.
    ///
    /// - Throws: An error if the test ends too early.
    @Test func measuresTheRoomBesideThePage() async throws {
        let measures = Measures()
        let blocks = Color.clear.onGeometryChange(for: BandExtent.self) {
            BandExtent($0)
        } action: {
            measures.extent = $0
        }
        let page = OpenPage(
            ScrollView { blocks.frame(height: 200) },
            in: CGSize(width: 874, height: 402),
            widthBesideCamera: Self.widthBesideCamera
        )
        while measures.extent.onPage == 0 { try await Task.sleep(for: .milliseconds(20)) }
        #expect(measures.extent == BandExtent(onPage: 750, besidePage: 62))
        withExtendedLifetime(page) {}
    }

    /// The ring goes on up to the edge of the window, and no further.
    ///
    /// - Throws: An error if the band has no ring, or no picture.
    @Test func showsTheRingUpToTheEdge() throws {
        let extent = BandExtent(onPage: 838, besidePage: Self.widthBesideCamera)
        let ring = try #require(BandRing(in: extent, textScale: 1))
        let band = Color.clear.background { BandArc(ring: ring) }
            .safeAreaPadding(.trailing, Self.widthBesideCamera)
            .frame(width: 900, height: 300)
        let picture = try #require(Picture(of: band))
        #expect(picture.isDrawn(in: CGRect(x: 895, y: 0, width: 4, height: 300)))
        #expect(!picture.isDrawn(in: CGRect(x: 901, y: 0, width: 4, height: 300)))
    }
}
