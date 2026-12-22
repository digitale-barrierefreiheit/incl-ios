import SwiftUI

/// Examples that tests and scripts find by their names.
extension View {
    /// Names an example, of which the script for the manual takes a picture.
    ///
    /// - Parameter name: The name of the picture.
    /// - Returns: The example, whose parts keep their own names.
    func exhibited(as name: String) -> some View {
        accessibilityElement(children: .contain).accessibilityIdentifier("example-\(name)")
    }
}
