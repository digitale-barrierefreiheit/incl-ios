import SwiftUI

/// Makes a button of the system look like one of the design system.
///
/// ```swift
/// Button { print() } label: { Label("Seite drucken", systemImage: "printer") }
///     .buttonStyle(.dbfSecondary)
/// ```
public struct DbfButtonStyle: ButtonStyle {
    /// How much weight the button has.
    let variant: DbfButtonVariant

    /// Where the action leads.
    var direction = DbfButtonDirection.forward

    /// Whether the button can do something now.
    ///
    /// Some buttons turn gray, but people can still press them to learn why.
    var isAvailable = true

    /// Whether the words stand closer to the frame, so that two buttons have room side by side.
    var isTight = false

    /// Draws the button.
    ///
    /// - Parameter configuration: The words of the button, and whether somebody presses it.
    /// - Returns: The button.
    public func makeBody(configuration: Configuration) -> some View {
        ButtonFace(configuration: configuration, look: self)
    }
}

/// Short names for the looks of buttons, such as `.buttonStyle(.dbfPrimary)`.
extension ButtonStyle where Self == DbfButtonStyle {
    /// The look of the most important action of a view.
    public static var dbfPrimary: DbfButtonStyle { DbfButtonStyle(variant: .primary) }

    /// The look of another action beside the most important one.
    public static var dbfSecondary: DbfButtonStyle { DbfButtonStyle(variant: .secondary) }

    /// The look of an action with little weight, like a link.
    public static var dbfQuiet: DbfButtonStyle { DbfButtonStyle(variant: .quiet) }
}
