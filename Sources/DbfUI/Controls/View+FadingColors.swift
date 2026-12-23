import SwiftUI

/// The motion of controls.
extension View {
    /// Lets the colors of a control fade from one state to the next.
    ///
    /// Only the colors move. If the control gets another place at the same time, such as below an error
    /// message, it stands there at once.
    ///
    /// - Parameter state: What decides the colors.
    /// - Returns: The control.
    func fadingColors(with state: some Equatable) -> some View {
        WholePoints { self }.animation(.colorChange, value: state).geometryGroup()
    }
}

/// How fast controls change.
extension Animation {
    /// The way from the colors of one state to those of another.
    static let colorChange = Animation.timingCurve(
        DbfTokens.Motion.standard,
        duration: DbfTokens.Motion.quick
    )
}
