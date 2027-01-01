import SwiftUI

/// The size of the ring of the logo in an emphasized band, and the room that it needs beside the words.
struct BandRing: Equatable {
    /// The narrowest band with a ring, at the default text size.
    ///
    /// In a narrower one it would run through the words.
    private static let narrowestBand: CGFloat = 768

    /// The width of the largest ring.
    private static let largestSize: CGFloat = 544

    /// The width of the ring as a share of the band.
    private static let shareOfBand: CGFloat = 0.42

    /// How much of the ring reaches into the band.
    ///
    /// The rest lies outside, behind the end of the lines.
    nonisolated static let visibleWidth: CGFloat = 0.65

    /// How much of the ring lies outside, above the band.
    nonisolated static let hiddenHeight: CGFloat = 0.4

    /// The width and the height of the whole ring.
    let size: CGFloat

    /// How far the words have to end before the end of the page, so that the ring never lies behind them.
    let roomBesideWords: CGFloat

    /// Fits a ring into a band, if there is room for it.
    ///
    /// - Parameters:
    ///   - band: How far the band reaches.
    ///   - textScale: How large the person reads.
    init?(in band: BandExtent, textScale: CGFloat) {
        guard band.width / textScale >= Self.narrowestBand else { return nil }
        size = min(Self.largestSize, band.width * Self.shareOfBand)
        let roomBesidePage = max(0, (band.onPage - DbfTokens.Sizes.layoutPageMax * textScale) / 2)
        roomBesideWords = max(0, size * Self.visibleWidth - roomBesidePage - band.besidePage)
    }
}

/// The arc of the ring that shines through an emphasized band, in the upper corner where lines end.
struct BandArc: View {
    /// The size of the ring.
    let ring: BandRing

    /// The part of the ring that lies inside the band, up to the edge of the window.
    ///
    /// VoiceOver skips it.
    var body: some View {
        Color.clear
            .overlay(alignment: .topTrailing) {
                Image("ring-outer", bundle: .module)
                    .resizable()
                    .frame(width: ring.size, height: ring.size)
                    .foregroundStyle(.dbf(.emphasisRing))
                    .alignmentGuide(.trailing) { $0.width * BandRing.visibleWidth }
                    .alignmentGuide(.top) { $0.height * BandRing.hiddenHeight }
            }
            .clipped()
            .accessibilityHidden(true)
            .ignoresSafeArea(edges: .horizontal)
    }
}
