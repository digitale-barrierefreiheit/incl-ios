import DbfUI

/// What somebody fills in to come to a meeting.
struct Registration {
    /// The parts of the form.
    enum Field {
        /// The address for messages.
        case email

        /// How somebody takes part.
        case participation
    }

    /// The address for messages.
    var email = ""

    /// How this person takes part, if they have chosen already.
    var participation: Participation?

    /// What is wrong or missing, in the order of the fields.
    var errors: DbfFormErrors<Field> {
        var messages: [(Field, String)] = []
        if !email.contains("@") {
            messages.append((.email, "Gib die E-Mail-Adresse mit @ ein, etwa name@example.org."))
        }
        if participation == nil {
            messages.append(
                (.participation, "Wähle aus, ob du vor Ort oder per Videotelefonie teilnimmst.")
            )
        }
        return DbfFormErrors(messages)
    }
}
