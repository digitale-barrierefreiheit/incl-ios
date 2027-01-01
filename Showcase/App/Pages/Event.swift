/// The next events of a made-up neighborhood.
enum Event: CaseIterable, Identifiable {
    /// People cook together.
    case cooking

    /// People talk about a book.
    case reading

    /// People repair things.
    case repairing

    /// People sing together.
    case singing

    /// People play together.
    case playing

    /// The event itself, which nothing else is equal to.
    var id: Self { self }

    /// What takes place.
    var name: String {
        switch self {
        case .cooking: "Kochkurs für alle"
        case .reading: "Lesekreis"
        case .repairing: "Reparatur-Café"
        case .singing: "Chorprobe"
        case .playing: "Spieleabend"
        }
    }

    /// What people do there.
    var text: String {
        switch self {
        case .cooking: "Wir kochen zusammen, auch mit wenig Erfahrung."
        case .reading: "Wir sprechen über ein Buch, das alle gelesen haben."
        case .repairing: "Bring mit, was kaputt ist. Wir reparieren es."
        case .singing: "Sing einfach mit. Noten musst du nicht kennen."
        case .playing: "Bring dein Lieblingsspiel mit."
        }
    }

    /// When it begins.
    var date: String {
        switch self {
        case .cooking: "Freitag, 9.\u{00A0}April, 18\u{00A0}Uhr"
        case .reading: "Montag, 12.\u{00A0}April, 17\u{00A0}Uhr"
        case .repairing: "Samstag, 17.\u{00A0}April, 14\u{00A0}Uhr"
        case .singing: "Dienstag, 20.\u{00A0}April, 18\u{00A0}Uhr"
        case .playing: "Freitag, 23.\u{00A0}April, 19\u{00A0}Uhr"
        }
    }
}
