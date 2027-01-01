/// What the components know about VoiceOver.
enum VoiceOver {
    /// How long VoiceOver needs to notice a view that has just appeared.
    ///
    /// Only then can it read the view.
    static let timeToNoticeViews = Duration.milliseconds(500)

    /// How long people have to stop writing before VoiceOver says what has changed.
    ///
    /// Otherwise it would say something new with every letter.
    static let pauseAfterWriting = Duration.milliseconds(1_500)
}
