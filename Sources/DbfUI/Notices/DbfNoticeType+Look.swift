/// How the types of notices look.
extension DbfNoticeType {
    /// The word that names the type.
    var word: String {
        switch self {
        case .error: Words.error
        case .warning: Words.warning
        case .info: Words.info
        case .success: Words.success
        case .important: Words.important
        }
    }

    /// The symbol before the word.
    var icon: DbfIcon {
        switch self {
        case .error: .statusError
        case .warning: .statusWarning
        case .info: .statusInfo
        case .success: .statusSuccess
        case .important: .statusImportant
        }
    }

    /// The color of the symbol and of the bar at the start of the notice.
    var accent: DbfColorRole {
        switch self {
        case .error: .error
        case .warning: .warning
        case .info: .info
        case .success: .success
        case .important: .important
        }
    }

    /// The line around the notice for people who have asked for more contrast.
    ///
    /// The pale surface hardly stands out from the page, so they would not see where the notice ends.
    ///
    /// - Parameter hasMoreContrast: Whether people have asked for more contrast.
    /// - Returns: The color of the bar, or nothing for everybody else.
    func frame(hasMoreContrast: Bool) -> Paint {
        hasMoreContrast ? Paint(accent) : .clear
    }

    /// The color behind the words.
    var surface: DbfColorRole {
        switch self {
        case .error: .errorSurface
        case .warning: .warningSurface
        case .info: .infoSurface
        case .success: .successSurface
        case .important: .importantSurface
        }
    }
}
