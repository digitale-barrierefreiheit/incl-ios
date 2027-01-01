/// A slide of a talk.
struct Slide: Identifiable {
    /// The slides of the talk in their order, with the words of the manual's example.
    static let talk = [
        Slide(title: "Inklusion beginnt online", lines: ["Wofür wir stehen"]),
        Slide(title: "Wo Barrieren stehen", lines: ["Teil 1 von 3"]),
        Slide(
            title: "Zu wenig Kontrast ist der häufigste Fehler auf Startseiten",
            lines: [
                "Zu wenig Kontrast: 83,9\u{202F}%", "Bild ohne Alternativtext: 53,1\u{202F}%",
                "Feld ohne Beschriftung: 51,0\u{202F}%", "Quelle: WebAIM Million 2026",
            ]
        ),
        Slide(
            title: "Zu blasse Schrift können viele nicht lesen",
            lines: ["Zu wenig Kontrast: 1,9\u{202F}:\u{202F}1", "Genug Kontrast: 13,2\u{202F}:\u{202F}1"]
        ),
        Slide(
            title: "Ein guter Link sagt, wohin er führt",
            lines: ["Unklar: „Hier klicken“", "Klar: „Fahrplan der Linie 45“"]
        ),
        Slide(title: "Wen Barrieren treffen", lines: ["Teil 2 von 3"]),
        Slide(
            title: "6,2 Millionen Erwachsene in Deutschland können nur eingeschränkt lesen und schreiben",
            lines: ["Deutsch sprechende Erwachsene von 18 bis 64 Jahren", "Quelle: LEO-Studie 2018"]
        ),
        Slide(title: "„Nichts über uns ohne uns“", lines: ["Grundsatz der Behindertenbewegung"]),
        Slide(title: "Was dagegen hilft", lines: ["Teil 3 von 3"]),
        Slide(
            title: "Gegen digitale Barrieren tun wir vier Dinge",
            lines: [
                "Aufklären: Barrieren sichtbar machen", "Vernetzen: Menschen zusammenbringen",
                "Beraten: unabhängig und gemeinnützig", "Verändern: Übersehenes zum Thema machen",
            ]
        ),
        Slide(
            title: "Vier Regeln helfen auf jeder Website",
            lines: [
                "Kontrast: Text gut lesbar", "Tastatur: alles erreichbar", "Untertitel: für jedes Video",
                "Sprache: kurze Sätze",
            ]
        ),
        Slide(
            title: "Teilhabe darf nicht an einem Bildschirm scheitern",
            lines: ["Digitale Barrierefreiheit e.V."]
        ),
        Slide(
            title: "So oft haben Startseiten weitere Fehler",
            lines: [
                "Leerer Link: 46,3\u{202F}%", "Leerer Button: 30,6\u{202F}%",
                "Sprache nicht angegeben: 13,5\u{202F}%", "Quelle: WebAIM Million 2026",
            ]
        ),
    ]

    /// What the slide says.
    let title: String

    /// Its other words, line by line.
    let lines: [String]

    /// The title, which no other slide has.
    var id: String { title }

    /// All words of the slide as text.
    var words: String { "\(title). \(lines.joined(separator: ". "))" }
}
