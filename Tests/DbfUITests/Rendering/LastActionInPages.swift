import Testing

/// Tests in which people use a control on a page.
///
/// The library remembers one action for the whole app. That is why these tests run one after the other.
@Suite(.serialized)
enum LastActionInPages {}
