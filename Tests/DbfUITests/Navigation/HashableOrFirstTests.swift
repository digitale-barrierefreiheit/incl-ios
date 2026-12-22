import Testing

@testable import DbfUI

/// People always see one of the areas of an app.
struct HashableOrFirstTests {
    /// An area that exists stays, and the first one stands in for any other, such as one that has gone after
    /// somebody has signed out.
    @Test func fallsBackToTheFirst() {
        #expect("events"[orFirstOf: ["home", "events"]] == "events")
        #expect("profile"[orFirstOf: ["home", "events"]] == "home")
        #expect("profile"[orFirstOf: []] == "profile")
    }

    /// People leave an area that has gone by choosing another one.
    @Test func followsTheChoice() {
        var area = "profile"
        area[orFirstOf: ["home", "events"]] = "events"
        #expect(area == "events")
    }
}
