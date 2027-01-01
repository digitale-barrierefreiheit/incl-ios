import UIKit

/// What the tab key of a connected keyboard does in a text area.
///
/// UIKit finds the methods by their names, which no other part of an app has.
extension UITextView {
    /// The commands by which a text area takes the tab key, or none where the key belongs to something else.
    ///
    /// Above the page, people reach the buttons of a question with it. And while they put a character
    /// together, it leads through the proposals for it.
    @objc(dbfTabKeyCommands) var tabKeyCommands: [UIKeyCommand]? {
        isWaiting || isComposing ? nil : WritingKey.allCases.map(\.command)
    }

    /// Whether people are at something above the page now, and not in this text.
    ///
    /// Behind a popover, the text stays open and takes every letter. Only the keyboard control leads people
    /// out of it into the popover. An iPhone shows a popover as a sheet, and then nobody writes behind it.
    private var isWaiting: Bool {
        guard let cover = pageController?.presentedViewController else { return false }
        return !(cover.activePresentationController is UIPopoverPresentationController) || hasLostFocus
    }

    /// Whether the keyboard control has led people to something else than this text.
    private var hasLostFocus: Bool {
        guard let item = UIFocusSystem.focusSystem(for: self)?.focusedItem else { return false }
        return item !== self
    }

    /// Whether people put a character together now, as in Japanese or Chinese.
    ///
    /// In other languages, the system proposes behind the caret how a sentence may go on. That is none.
    private var isComposing: Bool {
        guard let composed = markedTextRange, let caret = selectedTextRange?.end else { return false }
        return compare(composed.start, to: caret) == .orderedAscending
    }

    /// Leads people to the next field.
    @objc(dbfGoToNextField) func goToNextField() { lead(to: FieldsOnPage(around: self).field(after: self)) }

    /// Leads people back to the field before.
    @objc(dbfGoToPreviousField) func goToPreviousField() {
        lead(to: FieldsOnPage(around: self).field(before: self))
    }

    /// Leads people out of this text.
    ///
    /// - Parameter field: Where they write next, or nothing if there is no other field.
    private func lead(to field: UIView?) {
        guard let field else { return _ = resignFirstResponder() }
        field.becomeFirstResponder()
    }
}
