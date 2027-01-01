import Observation
import Testing

@testable import DbfUI

/// The time of a loading sign runs as long as something loads.
@MainActor
@Suite(.timeLimit(.minutes(1)))
struct LoadingCourseTests {
    /// The course of something that loads.
    private let course = LoadingCourse()

    /// People see something as soon as the first second is over, and nothing before.
    ///
    /// - Throws: An error if the test ends too early.
    @Test func passesTheFirstSecond() async throws {
        course.follow(true)
        #expect(course.stage == .unnoticed)
        try await waitUntilNoticed()
        #expect(course.stage == .usual)
    }

    /// The time goes on, however often somebody asks for it.
    ///
    /// - Throws: An error if the test ends too early.
    @Test func startsOnlyOnce() async throws {
        course.follow(true)
        try await Task.sleep(for: .milliseconds(700))
        course.follow(true)
        let start = ContinuousClock.now
        try await waitUntilNoticed()
        #expect(ContinuousClock.now - start < .milliseconds(900))
    }

    /// Whatever ends within a second is never noticed.
    ///
    /// - Throws: An error if the test ends too early.
    @Test func forgetsWhatEndsSoon() async throws {
        course.follow(true)
        course.follow(false)
        try await Task.sleep(for: .milliseconds(1_200))
        #expect(course.stage == .unnoticed)
    }

    /// A sign that people have noticed leaves by itself after the end, however soon that comes.
    ///
    /// It stays for a moment, in which VoiceOver learns of the end.
    ///
    /// - Throws: An error if the test ends too early.
    @Test func leavesAfterTheEnd() async throws {
        course.follow(true)
        try await waitUntilNoticed()
        course.follow(false)
        #expect(course.stage == .usual)
        try await Task.sleep(for: .milliseconds(100))
        #expect(course.stage == .unnoticed)
    }

    /// The next time starts anew, even if it begins as soon as the last one has ended.
    ///
    /// - Throws: An error if the test ends too early.
    @Test func startsAnew() async throws {
        course.follow(true)
        try await waitUntilNoticed()
        course.follow(false)
        course.follow(true)
        try await Task.sleep(for: .milliseconds(100))
        #expect(course.stage == .unnoticed)
        try await waitUntilNoticed()
        #expect(course.stage == .usual)
    }

    /// Waits until people see something.
    ///
    /// - Throws: An error if the test ends too early.
    private func waitUntilNoticed() async throws {
        while course.stage == .unnoticed { try await Task.sleep(for: .milliseconds(10)) }
    }
}
