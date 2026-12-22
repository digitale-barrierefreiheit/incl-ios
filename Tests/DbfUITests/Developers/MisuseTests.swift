import Testing

@testable import DbfUI

/// Developers learn while they test their app how to use a component so that everybody can use it.
struct MisuseTests {
    /// Only what is there is reported, always in the same order.
    @Test func picksWhatIsThere() {
        let findings: [Misuse: Bool] = [.cardCount: true, .mixedEmphasis: false, .unexplained: true]
        #expect(Misuse.found(findings) == [.unexplained, .cardCount])
        #expect(Misuse.found([:]).isEmpty)
    }

    /// Every message is a sentence of its own.
    ///
    /// - Parameter misuse: What is wrong.
    @Test(arguments: Misuse.allCases)
    func speaksInSentences(misuse: Misuse) {
        #expect(misuse.rawValue.first?.isUppercase == true)
        #expect(misuse.rawValue.last == ".")
    }
}
