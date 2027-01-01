import DbfUI
import SwiftUI

/// What makes websites and apps usable for more people.
enum Aid: CaseIterable, Identifiable {
    /// For people who do not use a finger or a mouse.
    case keyboard

    /// For people who do not hear the sound.
    case captions

    /// For people whose first language is a sign language.
    case signLanguage

    /// For people who read with their fingers.
    case braille

    /// For people who read better when a text is large.
    case textSize

    /// The aid itself, which nothing else is equal to.
    var id: Self { self }

    /// What people call the aid.
    var name: String {
        switch self {
        case .keyboard: "Tastatur"
        case .captions: "Untertitel"
        case .signLanguage: "Gebärdensprache"
        case .braille: "Brailleschrift"
        case .textSize: "Textgröße"
        }
    }

    /// The symbol of the aid.
    var icon: DbfIcon {
        switch self {
        case .keyboard: .keyboard
        case .captions: .captions
        case .signLanguage: .signLanguage
        case .braille: .braille
        case .textSize: .textSize
        }
    }

    /// Whom it helps.
    var benefit: LocalizedStringResource {
        switch self {
        case .keyboard: "Viele Menschen bedienen alles mit der Tastatur."
        case .captions: "Untertitel helfen auch dort, wo es laut ist."
        case .signLanguage: "Für viele gehörlose Menschen ist sie die erste Sprache."
        case .braille: "Eine Braillezeile macht jeden Text fühlbar."
        case .textSize: "Große Schrift hilft auch unterwegs."
        }
    }
}
