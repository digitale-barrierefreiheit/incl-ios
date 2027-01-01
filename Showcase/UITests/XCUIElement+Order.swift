import XCTest

/// The order in which VoiceOver reads the parts of the app.
extension XCUIElement {
    /// Finds the names of all parts of this element.
    ///
    /// The system also lists what VoiceOver never reads, such as the symbol of a button. It has the same name
    /// as the button, which therefore counts only once.
    ///
    /// - Returns: The names from the first to the last one, without the parts that have none.
    /// - Throws: An error if the element does not exist.
    func namesInOrder() throws -> [String] {
        try snapshot().names.reduce(into: []) { names, name in
            if !name.isEmpty, name != names.last { names.append(name) }
        }
    }
}

/// The parts of the app at one moment.
extension XCUIElementSnapshot {
    /// The names of this part and of everything in it.
    fileprivate var names: [String] {
        [label] + children.flatMap { $0.names }
    }
}
