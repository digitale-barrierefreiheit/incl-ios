import SwiftUI
import UIKit

/// The place of a view on its page, which the page can bring into view.
///
/// SwiftUI scrolls a list only to one of its rows, not to a part of it. UIKit finds every place.
@MainActor
final class Place {
    /// The time in which a page usually takes on a change.
    private static let moment = Duration.milliseconds(20)

    /// What marks the place while the view is on the page.
    fileprivate(set) weak var mark: UIView?

    /// Everything around the place that scrolls, from the inside to the outside.
    private var pages: [UIScrollView] {
        sequence(first: mark) { $0?.superview }.compactMap { $0 as? UIScrollView }
    }

    /// Waits until the view has its place on the page, a moment after SwiftUI lets it appear.
    ///
    /// - Returns: Whether the view is on the page. It is not if it has disappeared meanwhile.
    func isOnPage() async -> Bool {
        repeat {
            guard (try? await Task.sleep(for: Self.moment)) != nil else { return false }
        } while mark?.window == nil
        return true
    }

    /// Scrolls at once until people see the whole place, or its beginning if it is higher than the window.
    ///
    /// Nothing moves if they see it already.
    func comeIntoView() {
        guard let mark else { return }
        let beginning = CGRect(origin: .zero, size: CGSize(width: mark.bounds.width, height: 1))
        for page in pages {
            page.scrollVertically(to: mark.convert(mark.bounds, to: page), isAnimated: false)
            page.scrollVertically(to: mark.convert(beginning, to: page), isAnimated: false)
        }
    }
}

/// Views whose place is known.
extension View {
    /// Marks the place of a view.
    ///
    /// - Parameter place: What the library knows the place by, or nothing if it never looks for the view.
    /// - Returns: The view as it is.
    func marked(as place: Place?) -> some View {
        background {
            if let place { PlaceMark(place: place).accessibilityHidden(true) }
        }
    }
}

/// A view without content that is as large as the one in front of it.
private struct PlaceMark: UIViewRepresentable {
    /// The place.
    let place: Place

    /// Creates the mark, which leaves every touch to others.
    ///
    /// - Parameter context: The surroundings.
    /// - Returns: The mark.
    func makeUIView(context: Context) -> UIView {
        let mark = UIView()
        mark.isUserInteractionEnabled = false
        return mark
    }

    /// Tells the place where its mark is.
    ///
    /// - Parameters:
    ///   - mark: The mark.
    ///   - context: The surroundings.
    func updateUIView(_ mark: UIView, context: Context) {
        place.mark = mark
    }
}
