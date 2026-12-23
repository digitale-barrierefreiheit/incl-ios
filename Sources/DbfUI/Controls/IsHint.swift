import SwiftUI

/// Tells a row which of its parts help with the others.
struct IsHint: LayoutValueKey {
    /// A part is a control, unless it says something else.
    static let defaultValue = false
}
