/// A step through a carousel.
struct CarouselStep: Equatable {
    /// The place of the item that is in front after it.
    let front: Int

    /// Whether the list glides there, so that people see where the item comes from.
    let glides: Bool

    /// What VoiceOver says about it.
    let news: String
}
