import Testing

@testable import DbfUI

/// The navigation shows how much waits in an area, as far as it has room.
struct AreaCountTests {
    /// Nothing stands there if nothing waits, and more than two digits have no room.
    ///
    /// - Parameters:
    ///   - number: How much waits.
    ///   - words: What people see, if anything.
    @Test(arguments: [(0, nil), (-1, nil), (1, "1"), (99, "99"), (100, "99+"), (2_000, "99+")])
    func hasRoomForTwoDigits(number: Int, words: String?) {
        #expect(AreaCount(number: number).words == words)
    }
}
