/// Hears when people go on to something else while they wait for an answer: when they scroll or write, or
/// when they move the focus of a keyboard or of an assistive app.
@MainActor
final class ActionWatch {
    /// Hears people who scroll with a finger, a mouse or a trackpad.
    private let scrolling: ScrollListener

    /// Hears people who scroll in another way.
    private let gliding: GlideListener

    /// Hears people who write.
    private let writing: WritingListener

    /// Hears people who move the focus of a keyboard or of an assistive app.
    private let focus: FocusListener

    /// Begins to listen.
    ///
    /// - Parameter onGoingOn: What happens when people go on to something else.
    init(onGoingOn: @escaping @MainActor () -> Void) {
        scrolling = ScrollListener(onScroll: onGoingOn)
        gliding = GlideListener(onGliding: onGoingOn)
        writing = WritingListener(onWriting: onGoingOn)
        focus = FocusListener(onLeaving: onGoingOn)
    }

    /// Listens to people who have used a control, and no longer to what happens around the one before.
    ///
    /// - Parameter control: The place of the control.
    func listen(around control: Place) {
        if let window = control.mark?.window { scrolling.listen(in: window) }
        gliding.listen(to: control.pages)
        focus.listen(around: control)
    }
}
