import UIKit

/// The text that people write now, as UIKit knows it.
///
/// SwiftUI tells neither in which line people write nor where the bar on their keyboard stands.
@MainActor
struct WrittenText {
    /// The view of the system that takes what people write.
    let input: any UIView & UITextInput

    /// Finds the line in which people write.
    ///
    /// - Parameters:
    ///   - frame: Where the whole field stands on the page.
    ///   - page: The page.
    /// - Returns: The field with its line, or nothing if the text has no caret.
    func field(in frame: CGRect, on page: UIScrollView) -> WrittenField? {
        guard let caret = input.selectedTextRange?.end else { return nil }
        return WrittenField(
            frame: frame,
            text: input.convert(input.bounds, to: page),
            line: input.convert(input.caretRect(for: caret), to: page)
        )
    }

    /// Where the bar that the field sets on the keyboard stands in the window of the app.
    ///
    /// It is nothing if people see no bar.
    var bar: CGRect? {
        guard
            let accessory = input.inputAccessoryView,
            let keyboard = accessory.window,
            let window = input.window
        else { return nil }
        return keyboard.convert(accessory.convert(accessory.bounds, to: nil), to: window)
    }
}

/// The way to the text.
extension WrittenText {
    /// Finds the text on a page.
    ///
    /// It is nothing if people write elsewhere.
    ///
    /// - Parameter page: The page.
    init?(on page: UIScrollView) {
        guard let input = page.viewWithFocus as? any UIView & UITextInput else { return nil }
        self.init(input: input)
    }
}

/// The focus of the keyboard.
extension UIView {
    /// The view that has the focus, which is this one or one of its parts.
    fileprivate var viewWithFocus: UIView? {
        if isFirstResponder { return self }
        for part in subviews {
            if let view = part.viewWithFocus { return view }
        }
        return nil
    }
}
