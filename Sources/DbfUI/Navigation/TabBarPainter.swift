import UIKit

/// Colors the tab bar in which it appears.
final class TabBarPainter: UIViewController {
    /// How the numbers at the symbols look.
    ///
    /// Whatever changes them may also bring a new area, which stands in the bar only a moment later.
    var counts: CountLook {
        didSet { Task { paint() } }
    }

    /// Creates a painter.
    ///
    /// - Parameter counts: How the numbers at the symbols look.
    init(counts: CountLook) {
        self.counts = counts
        super.init(nibName: nil, bundle: nil)
    }

    /// Nobody loads a painter from a file.
    ///
    /// - Parameter coder: The file.
    @available(*, unavailable)
    required init?(coder: NSCoder) {
        nil
    }

    /// Colors the bar before people see it.
    ///
    /// Any later, a navigation that appears in a running app would keep the colors of the system until people
    /// go to another area.
    ///
    /// - Parameter animated: Whether the area appears with a motion.
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        paint()
    }

    /// Colors the names of the areas and the numbers at their symbols.
    private func paint() {
        guard let bar = tabBarController?.tabBar else { return }
        if #unavailable(iOS 26) { bar.unselectedItemTintColor = UIColor(.textMuted) }
        bar.items?.forEach(paintNumber)
    }

    /// Colors the number at the symbol of an area.
    ///
    /// iOS 26 asks for the color a second time for the current area.
    ///
    /// - Parameter area: The area in the bar.
    private func paintNumber(of area: UITabBarItem) {
        let palette = counts.palette(hasMoreContrast: false)
        area.badgeColor = UIColor(palette.fill.role)
        for state in [UIControl.State.normal, .selected] {
            area.setBadgeTextAttributes([.foregroundColor: UIColor(palette.words)], for: state)
        }
    }
}
