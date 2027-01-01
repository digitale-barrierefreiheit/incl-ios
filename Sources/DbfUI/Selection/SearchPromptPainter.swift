import UIKit

/// Colors the prompt in the search field of the page on which it appears.
final class SearchPromptPainter: UIViewController {
    /// What colors the prompt as long as the field may still get it anew.
    private var painting: Task<Void, Never>?

    /// Colors the prompt before people see it.
    ///
    /// - Parameter animated: Whether the page appears with a motion.
    override func viewIsAppearing(_ animated: Bool) {
        super.viewIsAppearing(animated)
        paint()
    }

    /// Goes on with the color, because from iOS 26 on, the field gets the prompt anew while the page appears.
    ///
    /// - Parameter animated: Whether the page has appeared with a motion.
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        keepPainting()
    }

    /// Colors the prompt again and again for a second.
    ///
    /// The system does not tell when it has changed the field.
    func keepPainting() {
        painting?.cancel()
        painting = Task {
            for _ in 1...10 where !Task.isCancelled {
                paint()
                try? await Task.sleep(for: .milliseconds(100))
            }
        }
    }

    /// Gives the prompt the color that hints have, which follows the device by itself.
    private func paint() {
        guard let field = searchField, let prompt = field.placeholder else { return }
        field.attributedPlaceholder = NSAttributedString(
            string: prompt,
            attributes: [.foregroundColor: UIColor(.textMuted)]
        )
    }

    /// The field in which people search on the page.
    private var searchField: UISearchTextField? {
        sequence(first: self as UIViewController, next: \.parent)
            .compactMap(\.navigationItem.searchController)
            .first?.searchBar.searchTextField
    }
}
