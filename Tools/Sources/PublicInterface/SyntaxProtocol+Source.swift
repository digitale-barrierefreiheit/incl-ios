import SwiftSyntax

/// Code that can be compared.
extension SyntaxProtocol {
    /// The code in one line, whatever line breaks it has.
    var source: String {
        trimmedDescription
            .replacing(#/\s+/#, with: " ")
            .replacing(#/([(<]) /#) { $0.output.1 }
            .replacing(#/ ([)>])/#) { $0.output.1 }
    }
}

/// A property as other modules see it.
extension PatternBindingSyntax {
    /// The colon and the type, if the code names it.
    var type: String {
        typeAnnotation?.source ?? ""
    }
}
