import SwiftUI

/// Where the system breaks a text.
extension Text.Layout {
    /// Whether the text has several lines, and none of them ends within a word.
    var breaksOnlyBetweenWords: Bool {
        count > 1 && allSatisfy { $0.hyphen == nil }
    }
}

/// The end of a line.
extension Text.Layout.Line {
    /// The hyphen that the system has set, if the line ends within a word.
    ///
    /// Such a hyphen is a piece of its own, unlike one that somebody has written.
    var hyphen: Text.Layout.Run? {
        guard count > 1, let last, last.count == 1 else { return nil }
        return last
    }
}
