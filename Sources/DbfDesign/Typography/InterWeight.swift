import CoreGraphics

/// How strong letters are.
///
/// The design system uses four weights of Inter.
enum InterWeight: CaseIterable {
    /// The weight of running text.
    case regular

    /// The weight of emphasis, labels and buttons.
    case semibold

    /// The weight of headings.
    case bold

    /// The strongest weight, for display headlines.
    case extrabold

    /// The place of the weight on the scale of OpenType fonts.
    var value: CGFloat {
        switch self {
        case .regular: DbfTokens.Weights.regular
        case .semibold: DbfTokens.Weights.semibold
        case .bold: DbfTokens.Weights.bold
        case .extrabold: DbfTokens.Weights.extrabold
        }
    }

    /// The next stronger weight, for people who have turned on bold text.
    var stronger: InterWeight {
        Self.allCases.first { $0.value > value } ?? self
    }
}
