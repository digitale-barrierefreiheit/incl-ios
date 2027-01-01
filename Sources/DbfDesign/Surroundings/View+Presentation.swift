import SwiftUI

/// What opens above a page.
extension View {
    /// Gives a sheet or a popover our ground, on which it starts afresh.
    ///
    /// By itself, it would take over the font and the colors of the place from which it opens. The words in
    /// its bar would then grow without end, until large text cuts them off.
    ///
    /// ```swift
    /// .sheet(isPresented: $isLinking) {
    ///     NavigationStack { LinkForm(address: $address) }.dbfPresentation()
    /// }
    /// ```
    ///
    /// - Returns: The content of the sheet or the popover, on a ground through which nothing shines.
    public func dbfPresentation() -> some View {
        modifier(FreshStart())
    }
}

/// Undoes what the place hands down from which a sheet or a popover opens.
private struct FreshStart: ViewModifier {
    /// The width of a popover, grown with the text size that people have chosen.
    ///
    /// Without it, a popover would be as wide as its longest sentence. A sheet has a width of its own.
    @ScaledMetric(relativeTo: .body)
    private var popoverWidth = DbfTokens.Measures.setting * DbfTokens.Sizes.textSizeBody

    /// The height of a popover, as soon as it is known how much of it would have to scroll.
    ///
    /// By itself, a popover with a bar would have room for texts that take one line only.
    @State private var popoverHeight: CGFloat?

    /// Sets the ground, the colors that are easy to read there, the font of the system and the size.
    ///
    /// The bar limits only this font. Texts of the content take our styles, as on every other page.
    ///
    /// - Parameter content: What stands in the sheet or the popover.
    /// - Returns: The content on its ground.
    func body(content: Content) -> some View {
        content
            .font(nil)
            .tracking(0)
            .lineSpacing(0)
            .textCase(nil)
            .takingColors(of: .page)
            .frame(idealWidth: popoverWidth, idealHeight: popoverHeight)
            .onScrollGeometryChange(for: CGFloat.self, of: \.neededHeight) { popoverHeight = $1 }
            .presentationBackground(.dbf(.surfaceRaised))
    }
}

/// How much room something takes that scrolls.
extension ScrollGeometry {
    /// The height with which nothing has to scroll, together with the bars above and below the content.
    var neededHeight: CGFloat {
        contentSize.height + contentInsets.top + contentInsets.bottom
    }
}
