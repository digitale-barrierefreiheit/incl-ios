import SwiftUI

/// Names all errors that a check has found after somebody has sent a form, and leads to each field.
///
/// It stands at the start of the form. Whenever a check finds errors, the page scrolls to the summary, and
/// VoiceOver reads its title. Without errors, it shows nothing.
///
/// ```swift
/// ScrollView {
///     DbfForm {
///         DbfErrorSummary(
///             "Deine Anmeldung wurde nicht gesendet.",
///             errors: model.errors,
///             focus: $focusedField,
///             voiceOverFocus: $voiceOverField,
///             position: $position
///         )
///         DbfTextField("E-Mail-Adresse", text: $model.email, error: model.errors[.email])
///             .focused($focusedField, equals: .email)
///             .id(Field.email)
///     }
/// }
/// .scrollPosition($position)
/// ```
public struct DbfErrorSummary<Field: Hashable & Sendable>: View {
    /// What has not worked.
    private let title: LocalizedStringKey

    /// The errors in the order of the fields.
    private let errors: DbfFormErrors<Field>

    /// The field in which people write.
    @FocusState<Field?>.Binding private var focusedField: Field?

    /// The field that VoiceOver reads.
    @AccessibilityFocusState<Field?>.Binding private var voiceOverField: Field?

    /// The part of the page that people see.
    @Binding private var position: ScrollPosition

    /// The last check to whose errors the summary has led people.
    ///
    /// Whoever comes back to the page later stays where they were.
    @State private var knownCheck: UUID?

    /// Whether VoiceOver reads the title.
    @AccessibilityFocusState private var isTitleRead: Bool

    /// Whether the title needs room for long words.
    @Environment(\.isRoomScarce) private var isRoomScarce

    /// The room between the title and the errors, and between two errors.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space2

    /// Creates a summary.
    ///
    /// - Parameters:
    ///   - title: What has not worked, such as that a message was not sent.
    ///   - errors: The errors of the last check.
    ///   - focus: The field in which people write. Give each text field its value with `focused(_:equals:)`.
    ///   - voiceOverFocus: The field that VoiceOver reads. Give each group and each dropdown its value with
    ///     `accessibilityFocused(_:equals:)`, because they do not take the focus of the keyboard.
    ///   - position: The part of the page that people see. Every field has its value as its `id(_:)`.
    public init(
        _ title: LocalizedStringKey,
        errors: DbfFormErrors<Field>,
        focus: FocusState<Field?>.Binding,
        voiceOverFocus: AccessibilityFocusState<Field?>.Binding,
        position: Binding<ScrollPosition>
    ) {
        self.title = title
        self.errors = errors
        _focusedField = focus
        _voiceOverField = voiceOverFocus
        _position = position
    }

    /// The summary, if there are errors.
    public var body: some View {
        if !errors.isEmpty {
            VStack(alignment: .leading, spacing: gap) {
                NoticeHeading(
                    type: .error,
                    title: Text(title),
                    titleStyle: isRoomScarce ? .noticeTitle : .heading4
                )
                .accessibilityFocused($isTitleRead)
                ForEach(errors.all) { error in
                    ErrorLink(message: error.message) { lead(to: error.field) }
                }
            }
            .modifier(NoticeSurface(type: .error))
            .dbfReadingWidth()
            .id(SummaryPlace())
            .task(id: errors.check) { await leadToTitle() }
        }
    }

    /// Puts the keyboard away, shows the summary and lets VoiceOver read its title.
    private func leadToTitle() async {
        guard knownCheck != errors.check else { return }
        knownCheck = errors.check
        focusedField = nil
        LastPress.shared.expectAnswer()
        position.scrollTo(id: SummaryPlace(), anchor: .top)
        do {
            try await Task.sleep(for: VoiceOver.timeToNoticeViews)
        } catch {
            return
        }
        isTitleRead = true
    }

    /// Leads people to a field: the page shows it, the keyboard opens if the field takes letters, and
    /// VoiceOver goes along.
    ///
    /// - Parameter field: The field.
    private func lead(to field: Field) {
        LastPress.shared.expectAnswer()
        position.scrollTo(id: field, anchor: .top)
        focusedField = field
        voiceOverField = field
    }
}

/// The place of the summary on the page, to which the page can scroll.
private struct SummaryPlace: Hashable, Sendable {}
