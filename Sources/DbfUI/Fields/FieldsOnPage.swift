import SwiftUI
import UIKit

/// The fields of a page in which people can write now.
@MainActor
struct FieldsOnPage {
    /// The fields in the order in which people come to them.
    private let fields: [UIView]

    /// Finds the fields on the page of a field.
    ///
    /// - Parameter field: The field.
    init(around field: UIView) {
        let page = field.pageController?.viewIfLoaded ?? field
        let direction = LayoutDirection(field.traitCollection.layoutDirection)
        let order = FieldOrder(direction: direction ?? .leftToRight)
        fields = page.fields.sorted {
            order.puts($0.convert($0.bounds, to: page), before: $1.convert($1.bounds, to: page))
        }
    }

    /// Finds the field after another one.
    ///
    /// - Parameter field: The other one.
    /// - Returns: The field. After the last one the first one follows, as on every page of the system.
    func field(after field: UIView) -> UIView? {
        self.field(1, from: field)
    }

    /// Finds the field before another one.
    ///
    /// - Parameter field: The other one.
    /// - Returns: The field. Before the first one stands the last one.
    func field(before field: UIView) -> UIView? {
        self.field(-1, from: field)
    }

    /// Finds the field some steps away from another one.
    ///
    /// - Parameters:
    ///   - steps: How many fields it stands behind the other one.
    ///   - field: The other one.
    /// - Returns: The field, or nothing if the other one is alone or does not stand on this page.
    private func field(_ steps: Int, from field: UIView) -> UIView? {
        guard fields.count > 1, let place = fields.firstIndex(where: { $0 === field }) else { return nil }
        return fields[(place + steps + fields.count) % fields.count]
    }
}

/// The fields among the parts of a view.
extension UIView {
    /// The fields of the system in which people can write now, in any order.
    ///
    /// When an app disables a text with several lines, SwiftUI leaves the text as it is. Only the view around
    /// it lets no finger in any more.
    fileprivate var fields: [UIView] {
        guard isUserInteractionEnabled else { return [] }
        return switch self {
        case is UITextField: canBecomeFirstResponder ? [self] : []
        case let text as UITextView: text.isEditable && canBecomeFirstResponder ? [self] : []
        default: subviews.flatMap(\.fields)
        }
    }
}
