/// What a notice is about.
///
/// The type decides its word, its symbol and its color.
public enum DbfNoticeType: CaseIterable, Sendable {
    /// Something has not worked.
    ///
    /// People have to do something or to wait.
    case error

    /// An action has consequences that nobody can undo.
    case warning

    /// Something more to know that helps in this place.
    case info

    /// An action has worked.
    case success

    /// A message that everybody should see.
    ///
    /// A view shows one of them at most.
    case important
}
