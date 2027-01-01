import SwiftUI

/// Gives the prompt in the search field of a page a color that people can read.
///
/// The prompt is the only name of the field that they see. The system writes it in a gray that is too pale,
/// and SwiftUI cannot change it. The view itself shows nothing.
struct SearchPromptColor: UIViewControllerRepresentable {
    /// What people have written into the field.
    ///
    /// The prompt comes back as soon as they have deleted it.
    let words: String

    /// Creates what finds the field.
    ///
    /// - Parameter context: The surroundings.
    /// - Returns: A controller without content.
    func makeUIViewController(context: Context) -> SearchPromptPainter {
        SearchPromptPainter()
    }

    /// Colors the prompt anew after every change of the words.
    ///
    /// - Parameters:
    ///   - painter: The controller without content.
    ///   - context: The surroundings.
    func updateUIViewController(_ painter: SearchPromptPainter, context: Context) {
        painter.keepPainting()
    }
}
