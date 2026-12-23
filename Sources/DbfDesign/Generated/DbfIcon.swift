/// A symbol of the design system, named after what it means.
public enum DbfIcon: String, CaseIterable, Sendable {
    /// „Schließen“
    case close

    /// „Suchen“
    case search

    /// „Menü“
    case menu

    /// „Zurück“
    case back

    /// „Weiter“
    case forward

    /// „Aufklappen“
    case expand

    /// „Zuklappen“
    case collapse

    /// „Externer Link“
    case external

    /// „Geschützter Bereich“
    case protected

    /// „Herunterladen“
    case download

    /// „Drucken“
    case print

    /// „Startseite“
    case home

    /// „E-Mail“
    case mail

    /// „Telefon“
    case phone

    /// „Ort“
    case location

    /// „Datum“
    case date

    /// „Nachrichten“
    case news

    /// „Verein“
    case association

    /// „Einstellungen“
    case settings

    /// „Barrierefreiheit“
    case accessibility

    /// „Brailleschrift“
    case braille

    /// „Untertitel“
    case captions

    /// „Audiodeskription“
    case audioDescription = "audio-description"

    /// „Gebärdensprache“
    case signLanguage = "sign-language"

    /// „Tastatur“
    case keyboard

    /// „Schriftgröße“
    case textSize = "text-size"

    /// „Kontrast“
    case contrast

    /// „Hell“
    case colorSchemeLight = "color-scheme-light"

    /// „Wie dein Gerät“
    case colorSchemeDevice = "color-scheme-device"

    /// „Dunkel“
    case colorSchemeDark = "color-scheme-dark"

    /// „Fehler“
    case statusError = "status-error"

    /// „Achtung“
    case statusWarning = "status-warning"

    /// „Hinweis“
    case statusInfo = "status-info"

    /// „Erledigt“
    case statusSuccess = "status-success"

    /// „Wichtig“
    case statusImportant = "status-important"
}
