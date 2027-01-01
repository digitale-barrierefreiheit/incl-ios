import DbfDesign
import Observation
import SwiftUI

@testable import DbfUI

/// A page with a button whose answer has no room in the window of a small phone.
struct AnswerPage: View {
    /// What a page is made of.
    enum Structure: CaseIterable {
        /// A stack that creates all parts at once.
        case stack

        /// A stack that creates a part only when people come near it.
        case lazyStack

        /// A list of the system.
        case list
    }

    /// What a test asks for.
    @MainActor
    @Observable
    final class Parts {
        /// The place of the button.
        let button = Place()

        /// The place of the notice.
        let notice = Place()

        /// The place of another button far below, so that people see only one of them at a time.
        let otherButton = Place()

        /// Whether the notice is there.
        var hasNotice = false
    }

    /// What the page is made of.
    let structure: Structure

    /// Whether the notice appears by itself.
    let isUnprompted: Bool

    /// The button and the notice.
    let parts: Parts

    /// The page.
    var body: some View {
        switch structure {
        case .stack: ScrollView { VStack { content } }
        case .lazyStack: ScrollView { LazyVStack { content } }
        case .list: List { content }
        }
    }

    /// The row far below in which the other button stands.
    private static let otherRow = 10

    /// The button near the lower edge of the window, what stands above it and what follows.
    @ViewBuilder private var content: some View {
        Color.clear.frame(height: 500)
        VStack {
            Color.clear.frame(height: DbfTokens.Sizes.targetIos).marked(as: parts.button)
            if parts.hasNotice { notice }
        }
        ForEach(0..<20, id: \.self) { number in
            Color.clear.frame(height: CGFloat(40 + number * 37 % 260))
                .marked(as: number == Self.otherRow ? parts.otherButton : nil)
        }
    }

    /// The answer, which is higher than the rest of the window.
    private var notice: some View {
        DbfNotice(
            .error,
            title: "Der Antrag wurde nicht gesendet.",
            announcement: .polite,
            isUnprompted: isUnprompted
        ) {
            Color.clear.frame(height: 120)
        }
        .marked(as: parts.notice)
    }
}
