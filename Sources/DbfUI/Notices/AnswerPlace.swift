import CoreGraphics

/// The place of a notice that may answer the last action.
struct AnswerPlace {
    /// Where the notice stands in its window.
    let notice: CGRect

    /// The height of the window.
    let windowHeight: CGFloat

    /// Tells whether the notice may answer the action at a control.
    ///
    /// It stands right below the control then. Whoever has used one far away has gone on to something else
    /// meanwhile, and the notice answers an earlier action.
    ///
    /// - Parameter control: Where the control stands in the window, or nowhere if it has vanished together
    ///   with what it has deleted.
    /// - Returns: Whether both are at most as far apart as the window is high.
    func answers(_ control: CGRect) -> Bool {
        control.isNull || distance(to: control) <= windowHeight
    }

    /// Measures the room between the notice and a control, whichever stands above the other.
    ///
    /// - Parameter control: Where the control stands in the window.
    /// - Returns: The height of the room.
    private func distance(to control: CGRect) -> CGFloat {
        max(notice.minY - control.maxY, control.minY - notice.maxY)
    }
}
