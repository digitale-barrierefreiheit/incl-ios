import SwiftUI

/// Shows how far something is, such as an upload.
///
/// Only what is really done counts. Where nobody knows how much that is, use ``DbfLoading``.
///
/// ```swift
/// DbfProgress(
///     "Protokoll.pdf wird hochgeladen",
///     isRunning: upload.isRunning,
///     value: upload.sent,
///     total: upload.size,
///     valueText: "12 von 20 MB",
///     doneLabel: "Protokoll.pdf ist hochgeladen.",
///     onCancel: { upload.cancel() }
/// ) {
///     DbfButton("Hochladen") { upload.start() }
/// }
/// ```
///
/// Leave it on the page while nothing goes on, so that VoiceOver can say the end.
public struct DbfProgress<Content: View>: View {
    /// A part that VoiceOver can read.
    private enum Part: Hashable {
        /// The bar with its words.
        case bar

        /// The button that stops what goes on.
        case button

        /// A view in the place of the bar while nothing goes on, beginning with zero.
        case content(Int)
    }

    /// What goes on.
    private let label: LocalizedStringResource

    /// Whether something goes on.
    private let isRunning: Bool

    /// How much is done.
    private let achievement: Achievement

    /// How much is done, in words.
    private let valueText: LocalizedStringResource

    /// What VoiceOver says if everything is done.
    private let doneLabel: LocalizedStringResource?

    /// What stops it.
    private let onCancel: (() -> Void)?

    /// What stands in the place of the bar while nothing goes on.
    private let content: Content

    /// The part that VoiceOver reads.
    @AccessibilityFocusState private var readPart: Part?

    /// The last change, as long as VoiceOver has not told people about it.
    @State private var change: ProgressChange?

    /// The room between two parts.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space2

    /// The room between two views in the place of the bar.
    @ScaledMetric(relativeTo: .body) private var contentGap = DbfTokens.Sizes.space6

    /// Creates a bar.
    ///
    /// - Parameters:
    ///   - label: What goes on. VoiceOver says it at the beginning.
    ///   - isRunning: Whether something goes on. Only then the bar shows.
    ///   - value: How much is done.
    ///   - total: How much there is to do.
    ///   - valueText: How much is done, in words, such as „3 von 8 Dateien“.
    ///   - doneLabel: What VoiceOver says at the end if everything is done.
    ///   - onCancel: What stops it. Without it, there is no button „Abbrechen“.
    ///   - content: What stands in the place of the bar while nothing goes on: the button that starts it, the
    ///     result, or a notice after an error. If VoiceOver has read a part of the bar at the end, it goes on
    ///     there.
    public init(
        _ label: LocalizedStringResource,
        isRunning: Bool,
        value: Double,
        total: Double = 100,
        valueText: LocalizedStringResource,
        doneLabel: LocalizedStringResource? = nil,
        onCancel: (() -> Void)? = nil,
        @ViewBuilder content: () -> Content
    ) {
        self.label = label
        self.isRunning = isRunning
        achievement = Achievement(done: value, total: total)
        self.valueText = valueText
        self.doneLabel = doneLabel
        self.onCancel = onCancel
        self.content = content()
    }

    /// The bar with its button, or what stands in its place.
    public var body: some View {
        VStack(alignment: .leading, spacing: isRunning ? gap : contentGap) {
            if isRunning {
                BarInWords(label: label, share: achievement.share, valueText: valueText)
                    .accessibilityFocused($readPart, equals: .bar)
                if let onCancel {
                    CancelButton(label: label, action: onCancel)
                        .accessibilityFocused($readPart, equals: .button)
                }
            } else {
                Group(subviews: content) { views in
                    ForEach(Array(views.enumerated()), id: \.element.id) { place, view in
                        view.accessibilityFocused($readPart, equals: .content(place))
                    }
                }
            }
        }
        .takingNeededHeight()
        .onChange(of: isRunning) {
            change = ProgressChange(isRunning: isRunning, isPartRead: readPart != nil, after: change)
        }
        .task(id: change) { await tellPeople() }
    }

    /// What VoiceOver says after a change: what goes on now, or that everything is done.
    var news: LocalizedStringResource? {
        if isRunning { label } else { achievement.isComplete ? doneLabel : nil }
    }

    /// Lets VoiceOver say what has changed, and before that go on to what stands here now if it has read
    /// something that is gone.
    private func tellPeople() async {
        guard let change else { return }
        if change.hasLostItsPlace { await readNewPart() }
        guard !Task.isCancelled else { return }
        if let news, change.isWorthSaying { Announcement(String(localized: news), priority: .low).post() }
        self.change = nil
    }

    /// Lets VoiceOver read what stands here now, as soon as it can, and waits until it does.
    ///
    /// Otherwise the first words there would cut off what it says besides.
    private func readNewPart() async {
        guard (try? await Task.sleep(for: VoiceOver.timeToNoticeViews)) != nil else { return }
        readPart = isRunning ? .bar : .content(0)
        try? await Task.sleep(for: VoiceOver.timeToNoticeViews)
    }
}
