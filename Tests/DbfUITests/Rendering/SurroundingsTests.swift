import DbfDesign
import SwiftUI
import Testing

@testable import DbfUI

/// Views learn from what surrounds them, also through the parts of the system.
@MainActor
@Suite(.timeLimit(.minutes(1)))
struct SurroundingsTests {
    /// The parts of the system that hold other views.
    enum Holder: CaseIterable {
        /// A page of a navigation.
        case navigation

        /// A row of a list.
        case list

        /// An area of an app.
        case area

        /// Puts a view into the part.
        ///
        /// - Parameter view: The view.
        /// - Returns: The part with the view in it.
        @MainActor @ViewBuilder
        func holding(_ view: some View) -> some View {
            switch self {
            case .navigation: NavigationStack { view }
            case .list: List { view }
            case .area:
                DbfNavigation(selection: .constant(1), destinations: [.init(1, "Start", icon: .home)]) { _ in
                    view
                }
            }
        }
    }

    /// Whatever stands on a surface knows it, also through the parts of the system.
    ///
    /// - Parameter holder: What stands between the surface and the view.
    /// - Throws: An error if the test ends too early, or if the view does not appear.
    @Test(arguments: Holder.allCases)
    func reachWhatStandsInThem(holder: Holder) async throws {
        let memory = Witness<DbfSurface>.Memory()
        let page = OpenPage(holder.holding(Witness(of: \.dbfSurface, memory: memory)).dbfSurface(.calm))
        let surface = try await value(in: memory)
        withExtendedLifetime(page) { #expect(surface == .calm) }
    }

    /// Waits until a view has heard something.
    ///
    /// - Parameter memory: Where the view writes down what it hears.
    /// - Returns: What it has heard.
    /// - Throws: An error if the test ends too early, or if the view does not appear.
    private func value<Value>(in memory: Witness<Value>.Memory) async throws -> Value {
        for _ in 0..<40 where memory.value == nil { try await Task.sleep(for: .milliseconds(250)) }
        return try #require(memory.value)
    }
}
