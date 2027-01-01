import SwiftUI

/// Says that something loads while nobody knows how long it takes.
///
/// It stands where the content appears later. Leave it there while nothing loads: it takes no room then, and
/// VoiceOver can say the end.
///
/// ```swift
/// DbfLoading(
///     "Die Termine werden geladen.",
///     isLoading: model.isLoading,
///     loadedLabel: "Die Termine sind geladen."
/// )
/// ```
///
/// The ring of the logo appears after a second and turns for five seconds. Then it stands still, and the
/// sentence goes on. After 15 seconds without an answer, an app gives up and shows a ``DbfNotice`` with a
/// button for the next attempt instead.
public struct DbfLoading: View {
    /// What loads, as a sentence.
    private let label: LocalizedStringResource

    /// Whether something loads.
    private let isLoading: Bool

    /// What the sign says besides if it takes longer.
    private let slowLabel: LocalizedStringResource?

    /// What VoiceOver says at the end.
    private let loadedLabel: LocalizedStringResource?

    /// How long something has loaded.
    @State private var course = LoadingCourse()

    /// Creates a loading sign.
    ///
    /// - Parameters:
    ///   - label: What loads, as a sentence.
    ///   - isLoading: Whether something loads.
    ///   - slowLabel: What the sign says besides as soon as the ring stands still. Without it, that is „Das
    ///     dauert länger als sonst.“
    ///   - loadedLabel: What VoiceOver says at the end to people who have heard of the beginning. Without it,
    ///     it says nothing, as after an error, of which a notice speaks.
    public init(
        _ label: LocalizedStringResource,
        isLoading: Bool,
        slowLabel: LocalizedStringResource? = nil,
        loadedLabel: LocalizedStringResource? = nil
    ) {
        self.label = label
        self.isLoading = isLoading
        self.slowLabel = slowLabel
        self.loadedLabel = loadedLabel
    }

    /// The sign, if something has loaded for longer than a second.
    ///
    /// Before, it is not a part of the page at all. Even a view without a size would leave a gap in a column,
    /// and an empty row in a list. That is why the time runs outside of the views.
    public var body: some View {
        course.follow(isLoading)
        return sign
    }

    /// The ring and the sentence, which leave the page as soon as VoiceOver knows of the end.
    @ViewBuilder private var sign: some View {
        if let sentence {
            ZStack {
                if isLoading { LoadingSign(sentence: sentence) }
            }
            .onChange(of: isLoading, sayEnd)
        }
    }

    /// What people read in this moment.
    private var sentence: String? {
        course.stage.sentence(
            about: String(localized: label),
            whenSlow: slowLabel.map { String(localized: $0) } ?? Words.takesLonger
        )
    }

    /// Lets VoiceOver say that everything is there, unless something loads again in the same moment.
    private func sayEnd() {
        guard !isLoading, let loadedLabel else { return }
        Announcement(String(localized: loadedLabel), priority: .low).post()
    }
}
