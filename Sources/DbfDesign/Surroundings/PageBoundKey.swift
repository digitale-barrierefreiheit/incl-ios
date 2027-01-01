import SwiftUI
import UIKit

/// Names something that views learn from what surrounds them, but only on the same page.
///
/// SwiftUI would tell it to popovers and sheets that open from there, too. A sheet that opens from a dark
/// band would then show white words on its white ground. What UIKit also knows stays where it belongs,
/// because UIKit begins anew with every popover and every sheet.
package protocol PageBoundKey: UITraitBridgedEnvironmentKey, UITraitDefinition {}

/// The way to UIKit and back.
extension PageBoundKey {
    /// Asks UIKit for the value.
    ///
    /// - Parameter traitCollection: What UIKit knows about the place of a view.
    /// - Returns: The value there.
    package static func read(from traitCollection: UITraitCollection) -> Value {
        traitCollection[Self.self]
    }

    /// Tells UIKit the value.
    ///
    /// - Parameters:
    ///   - mutableTraits: What UIKit knows about the place of a view.
    ///   - value: The value there.
    package static func write(to mutableTraits: inout any UIMutableTraits, value: Value) {
        mutableTraits[Self.self] = value
    }
}
