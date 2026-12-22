import DbfUI

/// What somebody fills in who comes to a meeting and wants its papers by post.
struct Attendance {
    /// The parts of the form that people have to fill in.
    enum Field {
        /// How somebody takes part.
        case participation

        /// The street and the number of the house.
        case street

        /// The federal state.
        case federalState
    }

    /// How this person takes part, if they have chosen already.
    var participation: Participation?

    /// The street and the number of the house.
    var street = ""

    /// What comes after street and number, such as the back of the house.
    var addressDetail = ""

    /// The federal state in which this person lives, if they have chosen one.
    var federalState: String?

    /// What is missing, in the order of the fields.
    var errors: DbfFormErrors<Field> {
        var messages: [(Field, String)] = []
        if participation == nil {
            messages.append(
                (.participation, "Wähle aus, ob du vor Ort oder per Videotelefonie teilnimmst.")
            )
        }
        if street.isEmpty { messages.append((.street, "Gib deine Straße und Hausnummer ein.")) }
        if federalState == nil { messages.append((.federalState, "Wähle dein Bundesland aus.")) }
        return DbfFormErrors(messages)
    }
}
