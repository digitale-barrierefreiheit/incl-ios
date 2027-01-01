import SwiftUI

/// The words that the components say by themselves, in the language of the app.
enum Words {
    /// What VoiceOver says about a button whose action goes on.
    static var loading: String { String(localized: "Wird geladen", bundle: .module) }

    /// What a loading sign says besides if it takes longer.
    static var takesLonger: String { String(localized: "Das dauert länger als sonst.", bundle: .module) }

    /// The button that stops what goes on.
    static var cancel: String { String(localized: "Abbrechen", bundle: .module) }

    /// Stands behind the question of a field or a group that people may leave empty.
    static var optional: String { String(localized: "(freiwillig)", bundle: .module) }

    /// What a dropdown shows as long as people have chosen nothing.
    static var pleaseChoose: String { String(localized: "Bitte wählen", bundle: .module) }

    /// Stands above the options of a list if none of them fits a search.
    static var nothingFound: String { String(localized: "Nichts gefunden", bundle: .module) }

    /// Stands during a search before the names of chosen options that do not fit it.
    static var alreadyChosen: String { String(localized: "Schon ausgewählt:", bundle: .module) }

    /// The button that closes a tip for good.
    static var closeTip: String { String(localized: "Hinweis schließen", bundle: .module) }

    /// The button above the keyboard that puts it away.
    static var closeKeyboard: String { String(localized: "Tastatur schließen", bundle: .module) }

    /// Names a notice about something that has not worked, and a wrong answer in a form.
    static var error: String { String(localized: "Fehler", bundle: .module) }

    /// Names a notice about an action whose consequences last.
    static var warning: String { String(localized: "Achtung", bundle: .module) }

    /// Names a notice with something that helps.
    static var info: String { String(localized: "Hinweis", bundle: .module) }

    /// Names a notice about something that has worked.
    static var success: String { String(localized: "Erledigt", bundle: .module) }

    /// Names a notice with a message that everybody should see.
    static var important: String { String(localized: "Wichtig", bundle: .module) }

    /// The message about an error in a field or a group.
    ///
    /// - Parameter message: What is wrong.
    /// - Returns: The message with the word for an error before it.
    static func error(_ message: String) -> String {
        remark(error, about: message)
    }

    /// Puts the word for a kind of message before the message.
    ///
    /// - Parameters:
    ///   - kind: The word.
    ///   - message: What the message says.
    /// - Returns: Both in one sentence.
    static func remark(_ kind: String, about message: String) -> String {
        String(localized: "\(kind): \(message)", bundle: .module)
    }

    /// Puts the word for a kind of message before the message, both as VoiceOver reads them.
    ///
    /// - Parameters:
    ///   - kind: The word.
    ///   - message: What the message says.
    /// - Returns: Both in one sentence.
    static func remark(_ kind: Text, about message: Text) -> Text {
        Text("\(kind): \(message)", bundle: .module)
    }

    /// How many options of a list people have chosen.
    ///
    /// - Parameters:
    ///   - number: How many they are.
    ///   - options: The number of all options with their name, such as „29 Sprachen“.
    /// - Returns: The words above the options.
    static func chosen(_ number: Int, of options: String) -> String {
        String(localized: "\(options), \(number) ausgewählt", bundle: .module)
    }

    /// Says that people have not chosen anything from a list yet.
    ///
    /// - Parameter options: The number of all options with their name, such as „29 Sprachen“.
    /// - Returns: The words above the options.
    static func noneChosen(of options: String) -> String {
        String(localized: "\(options), nichts ausgewählt", bundle: .module)
    }

    /// How many options of a list fit a search.
    ///
    /// - Parameter options: Their number with their name, such as „2 Sprachen“.
    /// - Returns: The words above the options.
    static func found(_ options: String) -> String {
        String(localized: "\(options) gefunden", bundle: .module)
    }

    /// How many characters a text may still have.
    ///
    /// - Parameter count: The number of characters.
    /// - Returns: The words below a text area.
    static func charactersLeft(_ count: Int) -> String {
        String(localized: "Noch \(count) Zeichen", bundle: .module)
    }

    /// How many characters a text has too many.
    ///
    /// - Parameter count: The number of characters.
    /// - Returns: The words below a text area.
    static func charactersTooMany(_ count: Int) -> String {
        String(localized: "\(count) Zeichen zu viel", bundle: .module)
    }

    /// Tells people that a link leaves the app.
    ///
    /// - Parameter link: The words of the link.
    /// - Returns: What VoiceOver says about the link.
    static func opensInBrowser(_ link: Text) -> Text {
        Text("\(link), öffnet sich im Browser", bundle: .module)
    }

    /// Tells people that they have to sign in where a link leads.
    ///
    /// - Parameter link: The words of the link.
    /// - Returns: What VoiceOver says about the link.
    static func needsSignIn(_ link: Text) -> Text {
        Text("\(link) (Anmeldung nötig)", bundle: .module)
    }
}
