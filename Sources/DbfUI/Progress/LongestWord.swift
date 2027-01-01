import SwiftUI

/// As wide as the longest word of a text, but without a height, and nobody sees or hears it.
///
/// Where it does not fit, words would break.
struct LongestWord: View {
    /// The text.
    private let text: String

    /// Prepares the measure of a text.
    ///
    /// - Parameter text: The text, which gets its style from outside.
    init(of text: String) {
        self.text = text
    }

    /// Every word in a line of its own.
    var body: some View {
        Text(verbatim: text.split(separator: " ").joined(separator: "\n"))
            .fixedSize()
            .hidden()
            .frame(height: 0)
    }
}
