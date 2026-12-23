import SwiftUI

/// A button that starts an action.
///
/// ```swift
/// DbfButton("Antrag absenden") { model.send() }
/// ```
public struct DbfButton: View {
    /// What the button does.
    private let title: LocalizedStringKey

    /// How much weight the button has.
    private let variant: DbfButtonVariant

    /// Where the action leads.
    private let direction: DbfButtonDirection

    /// Why people cannot use the button now.
    private let disabledReason: LocalizedStringKey?

    /// Whether the action goes on.
    private let isLoading: Bool

    /// What happens when somebody presses the button.
    private let action: () -> Void

    /// The room between the button and the reason below it.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space2

    /// Creates a button.
    ///
    /// - Parameters:
    ///   - title: What the button does.
    ///   - variant: How much weight the button has. A view has one primary button at most.
    ///   - direction: Where the action leads.
    ///   - disabledReason: Why people cannot use the button now. It makes the button unavailable and stands
    ///     below it.
    ///   - isLoading: Whether the action goes on. The button then ignores another press. A status text of the
    ///     app says what happens.
    ///   - action: What happens when somebody presses the button.
    public init(
        _ title: LocalizedStringKey,
        variant: DbfButtonVariant = .primary,
        direction: DbfButtonDirection = .forward,
        disabledReason: LocalizedStringKey? = nil,
        isLoading: Bool = false,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.variant = variant
        self.direction = direction
        self.disabledReason = disabledReason
        self.isLoading = isLoading
        self.action = action
    }

    /// The button, and below it the reason why people cannot use it.
    public var body: some View {
        VStack(alignment: .leading, spacing: gap) {
            Button(action: act) {
                if isLoading {
                    Label {
                        Text(title)
                    } icon: {
                        LoadingRing()
                    }
                } else {
                    Text(title)
                }
            }
            .buttonStyle(DbfButtonStyle(variant: variant, direction: direction))
            .disabled(disabledReason != nil)
            .accessibilityHint(ifPresent: disabledReason)
            .accessibilityValue(isLoading ? Words.loading : "")
            if let disabledReason { HintText(disabledReason, color: .text) }
        }
        .takingNeededHeight()
    }

    /// Starts the action, unless it goes on already.
    private func act() {
        guard !isLoading else { return }
        action()
    }
}
