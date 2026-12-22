import Testing

@testable import DbfUI

/// A checkbox puts its value into a set and takes it out again.
struct SetContainsTests {
    /// Setting an element changes only this element.
    @Test func switchesOneElement() {
        var days: Set = ["Montag", "Dienstag"]
        days[contains: "Mittwoch"] = true
        days[contains: "Montag"] = false
        #expect(days == ["Dienstag", "Mittwoch"])
        #expect(days[contains: "Mittwoch"])
        #expect(!days[contains: "Montag"])
    }
}
