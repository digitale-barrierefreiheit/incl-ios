import SwiftUI
import Testing

@testable import DbfUI

/// At most one section of an accordion is open, however an app remembers which one it is.
@MainActor
@Suite(.timeLimit(.minutes(1)))
struct AccordionMemoryTests {
    /// A way to what an app remembers, which does not keep it alive.
    @MainActor
    private final class Trace {
        /// What the app remembers, or nothing as soon as nobody needs it any more.
        private(set) weak var model: QuestionList.Model?

        /// Follows a trace.
        ///
        /// - Parameter model: What the app remembers.
        init(of model: QuestionList.Model) {
            self.model = model
        }
    }

    /// The place of the accordion.
    private let place = Place()

    /// A question that opens closes the former one.
    ///
    /// - Throws: An error if the test ends too early, or if the accordion does not appear.
    @Test func closesTheFormerQuestion() async throws {
        let model = QuestionList.Model()
        let page = OpenPage(QuestionList(model: model, place: place))
        for question in model.questions.indices {
            model.questions[question].isOpen = true
            try await page.waitUntilItRests(with: place)
            #expect(model.questions.indices.filter { model.questions[$0].isOpen } == [question])
        }
    }

    /// An app that remembers only the open question has closed the former one already.
    ///
    /// - Throws: An error if the test ends too early, or if the accordion does not appear.
    @Test func leavesTheNewQuestionOpen() async throws {
        let model = QuestionList.Model()
        let page = OpenPage(QuestionList(model: model, remembersOnlyOne: true, place: place))
        for question in model.questions {
            model.openQuestion = question.id
            try await page.waitUntilItRests(with: place)
            #expect(model.openQuestion == question.id)
        }
    }

    /// An app may take the open question away, such as when people search for others.
    ///
    /// - Throws: An error if the test ends too early, or if the accordion does not appear.
    @Test func opensAQuestionAfterTheFormerOneHasGone() async throws {
        let model = QuestionList.Model()
        let page = OpenPage(QuestionList(model: model, place: place))
        model.questions[4].isOpen = true
        try await page.waitUntilItRests(with: place)
        model.questions.removeLast(2)
        try await page.waitUntilItRests(with: place)
        model.questions[0].isOpen = true
        try await page.waitUntilItRests(with: place)
        #expect(model.questions.map(\.isOpen) == [true, false, false])
    }

    /// The accordion does not hold on to what an app remembers, once its page has gone.
    ///
    /// - Throws: An error if the test ends too early, or if the accordion does not appear.
    @Test func forgetsTheQuestionsWithItsPage() async throws {
        let trace = try await traceOfAClosedPage()
        for _ in 0..<40 where trace.model != nil { try await Task.sleep(for: .milliseconds(250)) }
        #expect(trace.model == nil)
    }

    /// Opens a page, lets people open two of its questions, and closes it again.
    ///
    /// - Returns: The way to what the app has remembered, if somebody still holds on to it.
    /// - Throws: An error if the test ends too early, or if the accordion does not appear.
    private func traceOfAClosedPage() async throws -> Trace {
        let model = QuestionList.Model()
        let page = OpenPage(QuestionList(model: model, place: place))
        for question in [0, 1] {
            model.questions[question].isOpen = true
            try await page.waitUntilItRests(with: place)
        }
        return Trace(of: model)
    }
}
