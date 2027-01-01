import SwiftUI

/// What a field or a group asks, and what helps people to answer.
struct Question {
    /// The words that name the field or the group.
    let label: LocalizedStringKey

    /// A sentence that helps with the answer, or says why nobody can give one now.
    var hint: LocalizedStringKey?

    /// What is wrong with the answer, without the word „Fehler:“ before it.
    var error: String?

    /// Whether people may leave the answer empty.
    var isOptional = false

    /// The question without what is wrong with its answer.
    var withoutError: Question {
        var question = self
        question.error = nil
        return question
    }

    /// The label as VoiceOver reads it: with the word for what is optional, and with the error message at the
    /// end.
    var spokenLabel: Text {
        spoken(name)
    }

    /// The label with the word for what is optional.
    var name: Text {
        isOptional ? Text("\(Text(label)) \(Text(verbatim: Words.optional))") : Text(label)
    }

    /// Adds the error message to words that VoiceOver reads.
    ///
    /// - Parameter words: The words of the field, or of one of the possibilities in a group.
    /// - Returns: The words with the error message at the end, if there is one.
    func spoken(_ words: Text) -> Text {
        guard let error else { return words }
        return Text("\(words), \(Text(verbatim: Words.error(error)))")
    }
}
