import SwiftSyntax

/// Reads what a file or a type offers to other modules.
struct DeclarationReader {
    /// The types around the declarations, each with a period behind it.
    let scope: String

    /// Reads a statement of a file, which may declare something.
    ///
    /// - Parameter statement: The statement.
    /// - Returns: What it offers.
    func entries(of statement: CodeBlockItemSyntax.Item) -> [InterfaceEntry] {
        statement.as(DeclSyntax.self).map(entries) ?? []
    }

    /// Reads a declaration and everything in it.
    ///
    /// - Parameter declaration: The declaration.
    /// - Returns: What it offers. This is nothing if other modules do not see it.
    private func entries(of declaration: DeclSyntax) -> [InterfaceEntry] {
        if let node = declaration.as(ExtensionDeclSyntax.self) {
            let condition = node.genericWhereClause.map { " \($0.source)" } ?? ""
            return entries(in: node, named: node.extendedType.source + condition)
        }
        if let node = declaration.as(EnumCaseDeclSyntax.self) {
            return node.elements.map { entry("case \($0.with(\.trailingComma, nil).source)") }
        }
        guard declaration.asProtocol((any WithModifiersSyntax).self)?.modifiers.isPublic == true else {
            return []
        }
        return typeEntries(of: declaration) ?? memberEntries(of: declaration)
    }

    /// Reads a type with all of its members.
    ///
    /// - Parameter declaration: The declaration.
    /// - Returns: What it offers, or nothing if it declares no type.
    private func typeEntries(of declaration: DeclSyntax) -> [InterfaceEntry]? {
        guard let type = declaration.asProtocol((any DeclGroupSyntax).self),
            let name = declaration.asProtocol((any NamedDeclSyntax).self)?.name.text
        else { return nil }
        let generics = declaration.asProtocol((any WithGenericParametersSyntax).self)?.genericParameterClause
        let signature = entry("\(type.introducer.text) \(name)\(generics?.source ?? "")")
        return [signature] + entries(in: type, named: name)
    }

    /// Reads what a type is and which members it has.
    ///
    /// - Parameters:
    ///   - type: The type or an extension of it.
    ///   - name: The name of the type.
    /// - Returns: What the type offers.
    private func entries(in type: any DeclGroupSyntax, named name: String) -> [InterfaceEntry] {
        let inherited = type.inheritanceClause?.inheritedTypes.map(\.type.source) ?? []
        let conformances = inherited.map { protocolName in
            InterfaceEntry(text: "\(scope)\(name): \(protocolName)", isConformance: true)
        }
        let members = DeclarationReader(scope: "\(scope)\(name).")
        return conformances + type.memberBlock.members.flatMap { members.entries(of: $0.decl) }
    }

    /// Reads a member of a type.
    ///
    /// - Parameter declaration: The declaration.
    /// - Returns: What it offers.
    private func memberEntries(of declaration: DeclSyntax) -> [InterfaceEntry] {
        switch declaration.as(DeclSyntaxEnum.self) {
        case .initializerDecl(let node):
            [entry("init\(node.optionalMark?.text ?? "")\(node.signature.source)")]
        case .functionDecl(let node):
            [entry("\(node.modifiers.typeMember)func \(node.name.text)\(node.signature.source)")]
        case .subscriptDecl(let node):
            [entry("subscript\(node.parameterClause.source) \(node.returnClause.source)")]
        case .variableDecl(let node):
            node.bindings.map { entry("\(node.modifiers.typeMember)var \($0.pattern.source)\($0.type)") }
        default:
            []
        }
    }

    /// Puts the types around a declaration before it.
    ///
    /// - Parameter declaration: The declaration.
    /// - Returns: The entry.
    private func entry(_ declaration: String) -> InterfaceEntry {
        InterfaceEntry(text: scope + declaration)
    }
}
