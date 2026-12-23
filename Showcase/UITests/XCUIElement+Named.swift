import XCTest

/// Parts of the app as people call them.
extension XCUIElement {
    /// Finds whatever VoiceOver calls by a name.
    ///
    /// The visible question of a field comes before the field itself. Whoever looks for the field has to name
    /// its type.
    ///
    /// - Parameters:
    ///   - type: The type of the element.
    ///   - name: What the name begins with.
    /// - Returns: The first element of this type with this name inside of this one.
    func element(_ type: XCUIElement.ElementType = .any, named name: String) -> XCUIElement {
        descendants(matching: type).matching(NSPredicate(format: "label BEGINSWITH %@", name)).firstMatch
    }
}
