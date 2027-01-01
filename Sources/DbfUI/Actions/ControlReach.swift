/// Whether people can reach a control while they wait for its answer.
enum ControlReach {
    /// It stands on the page in front of them.
    case open

    /// Something stands above its page, such as a question or a sheet.
    case covered

    /// It is no longer on the page.
    case gone
}
