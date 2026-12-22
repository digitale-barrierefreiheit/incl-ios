import SwiftUI
import UIKit

/// A view as large as people see it.
@MainActor
struct Measured {
    /// The size of the view.
    let size: CGSize

    /// Measures a view.
    ///
    /// - Parameters:
    ///   - view: The view.
    ///   - width: The room for the view, by default that between the margins of a small phone.
    ///   - textSize: The text size that people have chosen.
    init(_ view: some View, within width: CGFloat = 280, at textSize: DynamicTypeSize = .large) {
        let controller = UIHostingController(rootView: view.dynamicTypeSize(textSize))
        size = controller.sizeThatFits(in: CGSize(width: width, height: .greatestFiniteMagnitude))
    }
}
