import Testing

@testable import DbfUI

/// Bars and rings show what is really done, no more and no less.
struct AchievementTests {
    /// A bar never leaves its frame, and is empty as long as nobody knows how much there is to do.
    ///
    /// - Parameters:
    ///   - achievement: How much is done.
    ///   - share: How much of the bar is filled.
    @Test(arguments: [
        (Achievement(done: 0, total: 8), 0.0), (Achievement(done: 12, total: 20), 0.6),
        (Achievement(done: 5_350, total: 5_000), 1.0), (Achievement(done: -1, total: 8), 0.0),
        (Achievement(done: 0, total: 0), 0.0),
    ])
    func fillsABar(achievement: Achievement, share: Double) {
        #expect(achievement.share == share)
    }

    /// Something is done only if nothing is left.
    @Test func knowsItsEnd() {
        #expect(!Achievement(done: 7, total: 8).isComplete)
        #expect(Achievement(done: 8, total: 8).isComplete)
        #expect(Achievement(done: 5_350, total: 5_000).isComplete)
    }

    /// Nobody says that something is done as long as nobody knows how much there is to do.
    ///
    /// - Parameter unknown: What an app gets from the system meanwhile.
    @Test(arguments: [0, -1] as [Double])
    func hasNoEndWithoutAnAmount(unknown: Double) {
        #expect(!Achievement(done: 0, total: unknown).isComplete)
    }

    /// A segment is full only if it is reached completely, and the last one only with the goal.
    ///
    /// - Parameters:
    ///   - reached: How much of 5,000 is reached.
    ///   - segments: How many of the nine segments are full.
    @Test(arguments: [(0, 0), (555, 0), (556, 1), (4_300, 7), (4_999, 8), (5_000, 9), (5_350, 9)])
    func fillsSegments(reached: Double, segments: Int) {
        #expect(Achievement(done: reached, total: 5_000).fullSegments == segments)
    }

    /// Whole parts are never rounded down.
    @Test func countsExactly() {
        for segment in 0...9 {
            #expect(Achievement(done: Double(segment), total: 9).fullSegments == segment)
        }
    }

    /// A goal without an amount has an empty ring.
    @Test func leavesTheRingEmptyWithoutAGoal() {
        #expect(Achievement(done: 0, total: 0).fullSegments == 0)
    }

    /// What nobody knows yet, such as an average of nothing, fills neither a bar nor a ring.
    ///
    /// - Parameter unknown: How much is done of an amount.
    @Test(arguments: [
        Achievement(done: .nan, total: 8), Achievement(done: 1, total: .nan),
        Achievement(done: .infinity, total: .infinity),
    ])
    func showsNothingOfWhatNobodyKnows(unknown: Achievement) {
        #expect(unknown.share == 0)
        #expect(unknown.fullSegments == 0)
    }
}
