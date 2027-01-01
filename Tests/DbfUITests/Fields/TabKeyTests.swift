import Testing
import UIKit

@testable import DbfUI

/// A text area takes the tab key of a connected keyboard wherever the key leads to another field.
@MainActor
struct TabKeyTests {
    /// The text area.
    private let text = UITextView()

    /// Whether the text takes the key now, alone and with the shift key.
    private var takesTheKey: Bool { text.tabKeyCommands?.count == 2 }

    /// The key leads on while people write.
    @Test func takesTheKeyWhilePeopleWrite() {
        #expect(takesTheKey)
    }

    /// While people put a character together, as in Japanese, the key leads through the proposals for it.
    @Test func leavesTheKeyToProposalsForACharacter() {
        text.setMarkedText("に", selectedRange: NSRange(location: 1, length: 0))
        #expect(!takesTheKey)
        text.unmarkText()
        #expect(takesTheKey)
    }

    /// What the system proposes behind the caret does not keep the key from leading on.
    ///
    /// In English, this is how a sentence may go on.
    @Test func takesTheKeyBesideAProposalForASentence() {
        text.setMarkedText(" the calendar", selectedRange: NSRange(location: 0, length: 0))
        #expect(takesTheKey)
    }

    /// Above the page, the key belongs to what people see there, such as the buttons of a question.
    ///
    /// From iOS 26 on, the text stays open behind a question, but takes no letter.
    @Test func leavesTheKeyToAQuestion() {
        let question = UIAlertController(title: "Löschen?", message: nil, preferredStyle: .alert)
        withExtendedLifetime(CoveredPage(of: text, below: question)) {
            #expect(!takesTheKey)
        }
    }

    /// Behind a popover, people go on writing in the text, and so the key leads on there, too.
    @Test func takesTheKeyBehindAPopover() {
        withExtendedLifetime(CoveredPage(of: text, below: Popover(isSheet: false))) {
            #expect(takesTheKey)
        }
    }

    /// An iPhone shows a popover as a sheet, and nobody writes in a text behind a sheet.
    @Test func leavesTheKeyToASheetInThePlaceOfAPopover() {
        withExtendedLifetime(CoveredPage(of: text, below: Popover(isSheet: true))) {
            #expect(!takesTheKey)
        }
    }
}

/// A popover, or the sheet as which an iPhone shows it.
private final class Popover: UIViewController {
    /// Whether the system shows it as a sheet.
    private var isSheet = false

    /// What the system shows it with.
    override var activePresentationController: UIPresentationController? {
        isSheet
            ? UIPresentationController(presentedViewController: self, presenting: nil)
            : UIPopoverPresentationController(presentedViewController: self, presenting: nil)
    }

    /// Creates a popover.
    ///
    /// - Parameter isSheet: Whether the system shows it as a sheet.
    convenience init(isSheet: Bool) {
        self.init()
        self.isSheet = isSheet
        modalPresentationStyle = .popover
    }
}

/// A page with something above it.
private final class CoveredPage: UIViewController {
    /// What stands above the page.
    private var cover: UIViewController?

    /// What the page has opened.
    override var presentedViewController: UIViewController? { cover }

    /// Creates a page.
    ///
    /// - Parameters:
    ///   - text: The only view on the page.
    ///   - cover: What stands above the page.
    convenience init(of text: UIView, below cover: UIViewController) {
        self.init()
        self.cover = cover
        view = UIView()
        view.addSubview(text)
    }
}
