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
    var pages: [UIScrollView] {
        sequence(first: mark) { $0?.superview }.compactMap { $0 as? UIScrollView }
    }

    /// Where the view stands in its window, or nowhere if it is not on the page.
    var frame: CGRect {
        guard let mark, mark.window != nil else { return .null }
        return mark.convert(mark.bounds, to: nil)
    }

    /// Where the view stands on the screen, as assistive apps count it, or nowhere if it is not on the page.
    var frameOnScreen: CGRect { mark?.frameOnScreen ?? .null }

    /// Whether people can reach the view.
    var reach: ControlReach {
        guard let mark, mark.window != nil else { return .gone }
        return mark.isCovered ? .covered : .open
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
    /// Nothing moves if they see it already. A keyboard and the bar on it may still be open.
    func comeIntoView() {
        guard let mark else { return }
        let beginning = CGRect(origin: .zero, size: CGSize(width: mark.bounds.width, height: 1))
        for page in pages {
            let room = RoomAboveKeyboard(of: page)
            for part in [mark.bounds, beginning] {
                let covered = room.withCoveredRoom(mark.convert(part, to: page))
                page.scrollVertically(to: covered, isAnimated: false)
            }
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
