/// The badges that have the colors of notices.
extension DbfBadgeType {
    /// The type of notice with the same colors and the same meaning, if there is one.
    var notice: DbfNoticeType? {
        switch self {
        case .quiet, .emphasis, .emphasisInFrame, .emphasisFilled: nil
        case .error: .error
        case .warning: .warning
        case .info: .info
        case .success: .success
        case .important: .important
        }
    }
}
