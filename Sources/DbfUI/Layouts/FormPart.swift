import SwiftUI

/// What a part of a form is.
///
/// It decides how far the part stands from its neighbors, so that people see what belongs together.
enum FormPart {
    /// A field, a notice or a row of buttons.
    case field

    /// A question with its possibilities below each other.
    case group

    /// Fields that belong together, below their heading.
    case section

    /// The distance that the part needs from its neighbors, at the default text size.
    private var distance: CGFloat {
        switch self {
        case .field: DbfTokens.Sizes.space8
        case .group: DbfTokens.Sizes.space12
        case .section: DbfTokens.Sizes.space16
        }
    }

    /// The room between a question and its possibilities, at the default text size.
    ///
    /// Possibilities below each other bring room of their own above their words, and stay further away from
    /// an error message.
    ///
    /// - Parameter hasError: Whether an error message stands between the question and the possibilities.
    /// - Returns: The room.
    func roomAboveAnswers(hasError: Bool) -> CGFloat {
        guard self == .group else { return DbfTokens.Sizes.space2 }
        return hasError ? DbfTokens.Sizes.space6 : DbfTokens.Sizes.space4
    }

    /// Finds the room above each part of a form.
    ///
    /// Two neighbors keep the larger of the distances that they need.
    ///
    /// - Parameter parts: The parts in their order.
    /// - Returns: The room above each part, at the default text size. The first one needs none.
    static func rooms(above parts: [FormPart]) -> [CGFloat] {
        parts.prefix(1).map { _ in 0 } + zip(parts, parts.dropFirst()).map { max($0.distance, $1.distance) }
    }
}

/// What a form learns from its parts.
extension ContainerValues {
    /// What this part of a form is.
    @Entry var formPart: FormPart = .field
}
