import DbfUI
import SwiftUI

/// An area of an app for members.
enum Area {
    /// A welcome, where most apps begin.
    case home

    /// The next events.
    case events

    /// What the association has written to its members.
    case messages

    /// How people reach the association.
    case contact

    /// Describes the area for the navigation.
    ///
    /// - Parameter unread: How many messages nobody has read yet.
    /// - Returns: The area with its name and its symbol.
    func destination(unread: Int) -> DbfDestination<Area> {
        switch self {
        case .home: .init(self, "Start", icon: .home)
        case .events: .init(self, "Termine", icon: .date)
        case .messages:
            .init(self, "Nachrichten", icon: .mail, count: unread, countLabel: "\(unread) neue")
        case .contact: .init(self, "Kontakt", icon: .mail)
        }
    }

    /// The heading of the area.
    var title: LocalizedStringKey {
        switch self {
        case .home: "Willkommen"
        case .events: "Unsere Termine"
        case .messages: "Nachrichten"
        case .contact: "Schreib uns"
        }
    }

    /// What people find in the area.
    var summary: LocalizedStringKey {
        switch self {
        case .home: "Wir geben digitaler Inklusion eine Stimme."
        case .events: "Hier stehen die nächsten Veranstaltungen."
        case .messages: "Hier steht, was der Verein dir geschrieben hat."
        case .contact: "Hast du eine Barriere gefunden? Dann melde dich bei uns."
        }
    }
}
