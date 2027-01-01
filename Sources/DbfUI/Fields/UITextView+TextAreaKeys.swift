import ObjectiveC
import UIKit

/// The keys of a connected keyboard in a text area.
extension UITextView {
    /// What a text does in its own way in a text area, each with the method of this class that it follows.
    private static let waysOfTextArea: [Selector: Selector] = [
        #selector(UIResponder.pressesBegan(_:with:)): #selector(UIResponder.pressesBegan(_:with:)),
        #selector(UIResponder.pressesEnded(_:with:)): #selector(UIResponder.pressesEnded(_:with:)),
        #selector(getter: UIResponder.keyCommands): #selector(getter: UITextView.tabKeyCommands),
    ]

    /// Lets the return key start a new line in this text, and the tab key lead out of it.
    ///
    /// SwiftUI closes the text with the return key and sends the form of the app. As long as the key is down,
    /// it also refuses whatever people write, such as the word that they have just put together in Japanese.
    /// Nothing that SwiftUI offers prevents this. The text therefore gets a class of its own, as with
    /// key-value observing, in which the key does what it does in every text of UIKit. All other texts of the
    /// app stay as they are.
    func useTextAreaKeys() {
        guard let kind = object_getClass(self), !Self.hasTextAreaKeys(kind) else { return }
        guard let textArea = Self.withTextAreaKeys(kind) else { return }
        object_setClass(self, textArea)
    }

    /// Tells whether the keys already do in a class of texts what they do in a text area.
    ///
    /// - Parameter kind: The class.
    /// - Returns: Whether they do.
    private static func hasTextAreaKeys(_ kind: AnyClass) -> Bool {
        waysOfTextArea.allSatisfy { method, way in
            class_getMethodImplementation(kind, method) == class_getMethodImplementation(UITextView.self, way)
        }
    }

    /// Finds or makes a class whose texts are like those of another one, but for the keys.
    ///
    /// - Parameter kind: The other class.
    /// - Returns: The class, or nothing if the system does not allow another one.
    private static func withTextAreaKeys(_ kind: AnyClass) -> AnyClass? {
        let name = "DbfTextArea_" + NSStringFromClass(kind)
        if let known = NSClassFromString(name) { return known }
        guard let new = objc_allocateClassPair(kind, name, 0) else { return nil }
        for (method, way) in waysOfTextArea {
            guard let example = class_getInstanceMethod(UITextView.self, way) else { continue }
            class_addMethod(new, method, method_getImplementation(example), method_getTypeEncoding(example))
        }
        objc_registerClassPair(new)
        return new
    }
}
