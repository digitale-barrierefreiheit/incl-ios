import SwiftUI
import TipKit

/// Draws a tip of the system so that everybody can read and close it.
///
/// By itself, iOS shows the sentence of a tip in a gray that is too pale, and in iOS 18 the cross as well.
///
/// ```swift
/// TipView(CalendarTip(), arrowEdge: .bottom)
///     .tipViewStyle(.dbf)
///     .tipBackground(.dbf(.surfaceRaised))
/// ```
///
/// The style shows the title, the message and the actions of a tip, but no image.
public struct DbfTipViewStyle: TipViewStyle {
    /// Draws the tip.
    ///
    /// - Parameter configuration: The words of the tip.
    /// - Returns: What stands on the surface that iOS draws.
    public func makeBody(configuration: Configuration) -> some View {
        TipContent(configuration: configuration)
    }
}

/// The short name for the look of tips: `.tipViewStyle(.dbf)`.
extension TipViewStyle where Self == DbfTipViewStyle {
    /// The look of a tip that explains what is new right above it.
    public static var dbf: DbfTipViewStyle { DbfTipViewStyle() }
}
