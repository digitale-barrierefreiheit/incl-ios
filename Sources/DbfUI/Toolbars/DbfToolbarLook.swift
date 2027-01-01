/// The form of a toolbar.
///
/// All of its groups have the same one, and so have all toolbars of an app for the same task.
public enum DbfToolbarLook: CaseIterable, Sendable {
    /// Each button by itself, as everywhere else.
    case separate

    /// The buttons of a group touch and form a block, so that people tell several groups apart at a glance.
    case inBlocks

    /// One frame around the whole toolbar, whose buttons have no lines, as in many programs for texts.
    case inFrame
}
