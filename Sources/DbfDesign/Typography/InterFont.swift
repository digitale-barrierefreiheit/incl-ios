import CoreText
import SwiftUI

/// Inter, the typeface of the design system on screens, in one size and one weight.
///
/// Its l has a tail and its I has serifs, so that nobody takes I, l and 1 for each other.
struct InterFont {
    /// The features of the font that give the l its tail and the I its serifs.
    private static let features = ["cv05", "cv08"]

    /// The sizes for which the font has letters of their own.
    ///
    /// Larger text takes the last ones.
    private static let opticalSizes: ClosedRange<CGFloat> = 14...32

    /// The axis of the weight, which CoreText knows by the four letters `wght` as a number.
    private static let weightAxis = 0x7767_6874

    /// The axis of the optical size, which CoreText knows by the four letters `opsz` as a number.
    private static let opticalSizeAxis = 0x6F70_737A

    /// Whether the app knows the font file of this library, to which it is introduced only once.
    private static let isRegistered = Bundle.designSystem
        .url(forResource: "InterVariable", withExtension: "ttf")
        .map { CTFontManagerRegisterFontsForURL($0 as CFURL, .process, nil) }

    /// The font size in points.
    let size: CGFloat

    /// How strong the letters are.
    let weight: InterWeight

    /// The font for texts in SwiftUI.
    var font: Font {
        Font(platformFont)
    }

    /// The font as the system knows it.
    var platformFont: CTFont {
        _ = Self.isRegistered
        return CTFontCreateWithFontDescriptor(CTFontDescriptorCreateWithAttributes(attributes), size, nil)
    }

    /// What sets this font apart from other fonts and from other settings of Inter.
    private var attributes: CFDictionary {
        [
            kCTFontNameAttribute: "InterVariable",
            kCTFontVariationAttribute: [
                Self.weightAxis: weight.value,
                Self.opticalSizeAxis: min(
                    max(size, Self.opticalSizes.lowerBound),
                    Self.opticalSizes.upperBound
                ),
            ],
            kCTFontFeatureSettingsAttribute: Self.features.map { feature in
                [kCTFontOpenTypeFeatureTag: feature, kCTFontOpenTypeFeatureValue: 1] as [CFString: Any]
            },
        ] as [CFString: Any] as CFDictionary
    }
}
