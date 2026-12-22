/// How much weight a button has beside others.
public enum DbfButtonVariant: CaseIterable, Sendable {
    /// The most important action of a view, which has no more than one.
    case primary

    /// Another action beside the most important one.
    case secondary

    /// An action with little weight, which looks like a link.
    case quiet
}
