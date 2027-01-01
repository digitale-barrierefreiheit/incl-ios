import SwiftUI

/// A part of a page on a surface of its own, which reaches from one edge of the window to the other.
///
/// Texts, links and buttons on it take colors that are easy to read there.
///
/// ```swift
/// ScrollView {
///     VStack(spacing: 0) {
///         DbfSection {
///             DbfHeading("Termine", level: .h1)
///         }
///         DbfBand {
///             DbfHeading("Barriere melden", level: .h2)
///             DbfText(markdown: "Hast du eine Barriere gefunden? Dann melde dich bei uns.")
///         }
///     }
/// }
/// .dbfSurface(.page)
/// ```
///
/// A page has one emphasized band at most, for what it is really about. Forms never stand on a band, because
/// the color for errors is hard to read there.
public struct DbfBand<Content: View>: View {
    /// Whether the band is dark blue instead of pale.
    private let isEmphasized: Bool

    /// Whether the band goes without the ring of the logo.
    private let isRingHidden: Bool

    /// The blocks.
    private let content: Content

    /// How large the person reads.
    @TextScale private var textScale: CGFloat

    /// How far the band reaches.
    @State private var extent = BandExtent()

    /// Creates a band.
    ///
    /// - Parameters:
    ///   - isEmphasized: Whether the band is dark blue, for what the page is really about. Otherwise it is
    ///     pale and sets a part of the page apart quietly.
    ///   - isRingHidden: Whether an emphasized band goes without the ring of the logo, because another ring
    ///     is in view, such as the one in the logo itself.
    ///   - content: The blocks of the band, such as a heading, texts and buttons.
    public init(
        isEmphasized: Bool = false,
        isRingHidden: Bool = false,
        @ViewBuilder content: () -> Content
    ) {
        self.isEmphasized = isEmphasized
        self.isRingHidden = isRingHidden
        self.content = content()
    }

    /// The blocks on their surface, before the ring.
    public var body: some View {
        SectionBlocks(roomAtEnd: ring?.roomBesideWords ?? 0) { content }
            .background { if let ring { BandArc(ring: ring) } }
            .dbfSurface(isEmphasized ? .emphasis : .calm)
            .onGeometryChange(for: BandExtent.self) {
                BandExtent($0)
            } action: {
                extent = $0
            }
    }

    /// The ring, if there is one.
    private var ring: BandRing? {
        isEmphasized && !isRingHidden ? BandRing(in: extent, textScale: textScale) : nil
    }
}
