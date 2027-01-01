import SwiftUI
import UIKit

/// The words of a view as people see them on a screen.
@MainActor
struct SeenWords {
    /// Whether there are words, and dots do not take the place of any of them.
    let areWhole: Bool

    /// How many letters each line has, together with the hyphen that the system has set at its end.
    let lettersInLines: [Int]

    /// Where each line begins, from the edge of its text.
    let startsOfLines: [CGFloat]

    /// Looks at the words of a view.
    ///
    /// - Parameters:
    ///   - view: The view.
    ///   - pixelsPerPoint: How fine the screen is: two pixels on an iPad, and three on most iPhones.
    init(in view: some View, pixelsPerPoint: CGFloat) {
        let memory = TextWitness.Memory()
        let watched = view.overlayPreferenceValue(Text.LayoutKey.self) { texts in
            TextWitness(texts: texts, memory: memory)
        }
        let renderer = ImageRenderer(content: watched)
        renderer.scale = pixelsPerPoint
        renderer.render { _, draw in
            _ = UIGraphicsImageRenderer(size: CGSize(width: 1, height: 1)).image { draw($0.cgContext) }
        }
        areWhole = !memory.texts.isEmpty && !memory.texts.contains(where: \.layout.isTruncated)
        let lines = memory.texts.flatMap(\.layout)
        lettersInLines = lines.map { line in line.joined().count }
        startsOfLines = lines.map(\.typographicBounds.rect.minX)
    }
}

/// A view that remembers how the texts of another one are set.
private struct TextWitness: View {
    /// What a view remembers.
    @MainActor
    final class Memory {
        /// The texts as they have been set last.
        var texts: Text.LayoutKey.Value = []
    }

    /// The texts.
    let texts: Text.LayoutKey.Value

    /// Where the view writes down the texts.
    let memory: Memory

    /// Nothing that anybody sees.
    var body: some View {
        memory.texts = texts
        return Color.clear
    }
}
