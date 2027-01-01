import SwiftUI

/// Shows how much of a goal many people have reached together, such as donations.
///
/// The number counts most. Show a goal only when it is near, and name it in a text before.
///
/// ```swift
/// DbfGoal(
///     reached: 4300,
///     target: 5000,
///     value: "4.300 €",
///     label: "von 5.000 € für die Rampe am Nachbarschaftshaus"
/// )
/// ```
public struct DbfGoal: View {
    /// How much is reached.
    private let achievement: Achievement

    /// What is reached, with its unit.
    private let value: String

    /// How much it shall be, and what for.
    private let label: String

    /// Whether the ring of the logo stands beside the number instead of the bar below it.
    private let showsRing: Bool

    /// Creates a goal.
    ///
    /// - Parameters:
    ///   - reached: How much is reached.
    ///   - target: How much it shall be.
    ///   - value: What is reached, as a number with its unit.
    ///   - label: How much it shall be, and what for. If the goal is reached, the text says so.
    ///   - showsRing: Whether the ring of the logo stands beside the number instead of the bar below it. A
    ///     page has one ring at most, and only if it is mainly about this goal.
    public init(
        reached: Double,
        target: Double,
        value: LocalizedStringResource,
        label: LocalizedStringResource,
        showsRing: Bool = false
    ) {
        achievement = Achievement(done: reached, total: target)
        self.value = String(localized: value)
        self.label = String(localized: label)
        self.showsRing = showsRing
    }

    /// The number with its words, which VoiceOver reads together, and the bar or the ring.
    public var body: some View {
        content
            .takingNeededHeight()
            .accessibilityElement(children: .combine)
    }

    /// The goal in the form that the app has chosen.
    @ViewBuilder private var content: some View {
        if showsRing {
            RingBesideWords(fullSegments: achievement.fullSegments, value: value, label: label)
                .dbfReadingWidth()
        } else {
            GoalWords(value: value, label: label) { ProgressBar(share: achievement.share) }
                .modifier(LineWidth(DbfTokens.Measures.setting))
        }
    }
}
