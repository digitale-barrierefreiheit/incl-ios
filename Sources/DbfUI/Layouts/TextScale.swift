import SwiftUI

/// How large a person reads compared with the default text size.
///
/// A width that is enough for two columns at the default text size is too narrow for them when the text is
/// larger.
@propertyWrapper
struct TextScale: DynamicProperty {
    /// The size of running text, grown with the text size that people have chosen.
    @ScaledMetric(relativeTo: .body) private var textSize = DbfTokens.Sizes.textSizeBody

    /// The scale.
    ///
    /// It is 1 at the default text size and 2 when letters are twice as large.
    var wrappedValue: CGFloat {
        textSize / DbfTokens.Sizes.textSizeBody
    }
}
