import Testing
import UIKit

@testable import DbfUI

/// The library finds the text view of the system by the view behind it.
@MainActor
struct TextViewPlaceTests {
    /// The size of every view.
    private static let size = CGSize(width: 320, height: 100)

    /// Only the text view at the same place counts, whatever else stands on the page.
    @Test func findsTheTextInFront() {
        let page = UIView()
        let mark = UIView(frame: frame(below: 200))
        let text = UITextView(frame: frame(below: 200))
        for part in [UITextView(frame: frame(below: 0)), mark, text] { page.addSubview(part) }
        #expect(mark.textViewInFront === text)
    }

    /// A page without a text view at this place has none to offer.
    @Test func findsNothingBesideTheText() {
        let page = UIView()
        let mark = UIView(frame: frame(below: 200))
        for part in [UITextView(frame: frame(below: 0)), mark] { page.addSubview(part) }
        #expect(mark.textViewInFront == nil)
    }

    /// The search looks into each view only once.
    ///
    /// SwiftUI puts many views into each other. If it looked twice, it would take twice as long with each of
    /// them, and the app would stand still for seconds.
    @Test func looksIntoEachViewOnce() {
        let page = UIView()
        let layers = (1...12).map { _ in WatchedView(frame: frame(below: 0)) }
        let mark = UIView(frame: frame(below: 0))
        let text = UITextView(frame: frame(below: 0))
        page.addSubview(mark)
        for (outer, inner) in zip([page] + layers, layers + [text]) { outer.addSubview(inner) }
        for layer in layers { layer.lookCount = 0 }
        #expect(mark.textViewInFront === text)
        #expect(layers.map(\.lookCount) == Array(repeating: 1, count: layers.count))
    }

    /// Tells where a view stands.
    ///
    /// - Parameter distance: How far it stands below the beginning of the page.
    /// - Returns: Its place.
    private func frame(below distance: CGFloat) -> CGRect {
        CGRect(origin: CGPoint(x: 0, y: distance), size: Self.size)
    }
}

/// A view that counts how often somebody looks into it.
private final class WatchedView: UIView {
    /// How often somebody has asked for its parts.
    var lookCount = 0

    /// The parts of the view.
    override var subviews: [UIView] {
        lookCount += 1
        return super.subviews
    }
}
