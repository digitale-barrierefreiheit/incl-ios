import SwiftUI

/// Where a disclosure stands, which decides how it looks.
enum DisclosurePlace {
    /// Below the text that it explains.
    case text

    /// Between the other sections of an accordion.
    case accordion

    /// What VoiceOver knows about the title, besides that it opens something.
    var titleTraits: AccessibilityTraits {
        switch self {
        case .text: []
        case .accordion: .isHeader
        }
    }

    /// The height below which the row of the title never shrinks.
    var rowHeight: CGFloat {
        switch self {
        case .text: DbfTokens.Sizes.targetIos
        case .accordion: DbfTokens.Sizes.targetIos + DbfTokens.Sizes.space2
        }
    }

    /// The distance between the title and what it opens, at the default text size.
    var distanceToTitle: CGFloat {
        switch self {
        case .text: DbfTokens.Sizes.space2
        case .accordion: DbfTokens.Sizes.space1
        }
    }

    /// The distance between what the title opens and whatever comes next, at the default text size.
    var distanceToNext: CGFloat {
        switch self {
        case .text: DbfTokens.Sizes.space2
        case .accordion: DbfTokens.Sizes.space6
        }
    }

    /// Whether a line at the start of the content shows where it ends.
    var hasLine: Bool {
        self == .text
    }
}

/// What a disclosure learns from its surroundings.
extension EnvironmentValues {
    /// Where a disclosure stands.
    @Entry var disclosurePlace: DisclosurePlace = .text
}
