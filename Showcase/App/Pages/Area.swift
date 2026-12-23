import DbfUI
import SwiftUI

/// An area of an app for members.
enum Area: CaseIterable {
    /// A welcome, where most apps begin.
    case home

    /// The next events.
    case events

    /// How people reach the association.
    case contact

    /// The area in the navigation.
    var destination: DbfDestination<Area> {
        switch self {
        case .home: .init(self, "Start", icon: .home)
        case .events: .init(self, "Termine", icon: .date)
        case .contact: .init(self, "Kontakt", icon: .mail)
        }
    }

    /// The heading of the area.
    var title: LocalizedStringKey {
        switch self {
        case .home: "Willkommen"
        case .events: "Unsere Termine"
        case .contact: "Schreib uns"
        }
    }

    /// What people find in the area.
    var summary: LocalizedStringKey {
        switch self {
        case .home: "Wir geben digitaler Inklusion eine Stimme."
        case .events: "Hier stehen die nächsten Veranstaltungen."
        case .contact: "Hast du eine Barriere gefunden? Dann melde dich bei uns."
        }
    }
}
