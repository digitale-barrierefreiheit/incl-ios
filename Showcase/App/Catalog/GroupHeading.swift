import DbfUI
import SwiftUI

/// The heading of a group in a list, darker than the gray of the system, which is hard to read.
struct GroupHeading: View {
    /// What the rows have in common.
    private let title: LocalizedStringKey

    /// Creates a heading.
    ///
    /// - Parameter title: What the rows have in common.
    init(_ title: LocalizedStringKey) {
        self.title = title
    }

    /// The words.
    var body: some View {
        Text(title).dbfTextStyle(.label).foregroundStyle(.dbf(.text))
    }
}
