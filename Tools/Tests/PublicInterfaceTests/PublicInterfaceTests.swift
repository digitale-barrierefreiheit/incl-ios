import Testing

@testable import PublicInterface

/// Only what other modules see belongs to the interface.
struct PublicInterfaceTests {
    /// Reads one piece of code.
    ///
    /// - Parameter source: The code.
    /// - Returns: Its interface.
    private func interface(of source: String) -> PublicInterface {
        PublicInterface(sources: [source])
    }

    /// Types and members count if they are public.
    @Test func findsPublicDeclarations() {
        let source = """
            public struct Card<Content: View>: View {
                let title: String
                public init(_ title: String, @ViewBuilder content: () -> Content) { self.title = title }
                public var body: some View { Text(title) }
                public static func plain() -> Card { fatalError() }
                public subscript(_ index: Int) -> String? { nil }
            }
            struct Hidden { public init() {} }
            """
        #expect(
            interface(of: source).declarations == [
                "struct Card<Content: View>",
                "Card.init(_ title: String, @ViewBuilder content: () -> Content)",
                "Card.var body: some View",
                "Card.static func plain() -> Card",
                "Card.subscript(_ index: Int) -> String?",
            ]
        )
    }

    /// Every case of a public enumeration is public.
    @Test func findsCases() {
        let source = "public enum Style { case list, buttons(isWide: Bool = false) }"
        let expected: Set = ["enum Style", "Style.case list", "Style.case buttons(isWide: Bool = false)"]
        #expect(interface(of: source).declarations == expected)
    }

    /// What a type is stands apart from what it declares.
    @Test func findsConformances() {
        let source = "public struct Card: View, Sendable {}\nextension Card: Equatable {}"
        #expect(interface(of: source).conformances == ["Card: View", "Card: Sendable", "Card: Equatable"])
    }

    /// Members in an extension belong to the extended type.
    @Test func findsMembersOfExtensions() {
        let source = "extension Style where Self == Quiet { public static var quiet: Quiet { get } }"
        #expect(interface(of: source).declarations == ["Style where Self == Quiet.static var quiet: Quiet"])
    }

    /// Line breaks do not matter.
    @Test func ignoresLineBreaks() {
        let short = "public struct Card { public init(_ title: String, isWide: Bool = false) }"
        let long = """
            public struct Card {
                public init(
                    _ title: String,
                    isWide: Bool = false
                )
            }
            """
        #expect(interface(of: short).declarations == interface(of: long).declarations)
    }
}
