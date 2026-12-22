/// What the components know about VoiceOver.
enum VoiceOver {
    /// How long VoiceOver needs to notice a view that has just appeared.
    ///
    /// Only then can it read the view.
    static let timeToNoticeViews = Duration.milliseconds(500)
}
