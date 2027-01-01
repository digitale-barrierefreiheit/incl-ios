/// A line whose look people change with the buttons above it, and can bring back.
struct LineOfText {
    /// What the line is.
    enum Kind {
        /// A part of the running text.
        case paragraph

        /// The title of what follows.
        case heading

        /// One of several things in no order.
        case entry

        /// One of several steps in their order.
        case step
    }

    /// How the line looks.
    struct Look {
        /// What the line is.
        private(set) var kind = Kind.paragraph

        /// Whether somebody has made the line bold, which headings always are.
        var isBold = false

        /// Whether the line is of a certain kind.
        ///
        /// Whoever turns a kind off gets a part of the running text again.
        ///
        /// - Parameter kind: The kind.
        subscript(is kind: Kind) -> Bool {
            get { self.kind == kind }
            set { self.kind = newValue ? kind : .paragraph }
        }
    }

    /// How the line has looked, from the first look to the last one.
    private var looks = [Look(), Look(isBold: true)]

    /// Which of these looks people see.
    private var place = 1

    /// How the line looks now.
    ///
    /// A new look follows this one, and nothing comes after it.
    var look: Look {
        get { looks[place] }
        set {
            looks = looks.prefix(place + 1) + [newValue]
            place += 1
        }
    }

    /// Whether the line has looked different before.
    var hasEarlierLook: Bool { place > 0 }

    /// Whether somebody has brought an earlier look back.
    var hasLaterLook: Bool { place < looks.count - 1 }

    /// Goes back to the look before this one.
    ///
    /// - Returns: What has changed, for people who cannot see it.
    mutating func undo() -> String {
        place -= 1
        return change(since: looks[place + 1])
    }

    /// Goes on to the look after this one.
    ///
    /// - Returns: What has changed, for people who cannot see it.
    mutating func redo() -> String {
        place += 1
        return change(since: looks[place - 1])
    }

    /// Says which button is on or off again.
    ///
    /// - Parameter before: How the line has looked until now.
    /// - Returns: A sentence with the words of the button.
    private func change(since before: Look) -> String {
        guard before.kind != look.kind else { return sentence(about: "Fett", isOn: look.isBold) }
        let isOn = look.kind != .paragraph
        return switch isOn ? look.kind : before.kind {
        case .heading, .paragraph: sentence(about: "Überschrift", isOn: isOn)
        case .entry: sentence(about: "Liste", isOn: isOn)
        case .step: sentence(about: "Nummerierung", isOn: isOn)
        }
    }

    /// Says that a button is on or off again.
    ///
    /// - Parameters:
    ///   - button: The words of the button.
    ///   - isOn: Whether it is on.
    /// - Returns: The sentence.
    private func sentence(about button: String, isOn: Bool) -> String {
        "„\(button)“ ist wieder \(isOn ? "eingeschaltet" : "ausgeschaltet")."
    }
}
