/// Something that opens from an example, such as a page, and that has a picture of its own.
struct Opening {
    /// What opens from the examples, by the names of these.
    static let all = [
        "selection-list": Opening(
            name: "selection-list-open",
            opener: "Welche Sprachen kannst du?",
            closer: "Zurück"
        ),
        "toolbar-text": Opening(
            name: "toolbar-reason",
            opener: "Wiederholen",
            closer: "Es gibt nichts zu wiederholen."
        ),
        "dialog-question": Opening(
            name: "dialog-question-open",
            opener: "Entwurf löschen",
            closer: "Abbrechen"
        ),
        "dialog-task": Opening(name: "dialog-task-open", opener: "Link einfügen", closer: "Abbrechen"),
        "popover-settings": Opening(
            name: "popover-settings-open",
            opener: "Untertitel einstellen",
            closer: "Fertig"
        ),
        "popover-explanation": Opening(
            name: "popover-explanation-open",
            opener: "Was ist Audiodeskription?",
            closer: "Fertig"
        ),
        "popover-on-emphasis": Opening(
            name: "popover-on-emphasis-open",
            opener: "Was ist Audiodeskription?",
            closer: "Fertig"
        ),
    ]

    /// The name of its picture in the manual.
    let name: String

    /// What people press to open it.
    let opener: String

    /// What people press to close it.
    let closer: String
}
