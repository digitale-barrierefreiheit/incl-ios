/// One thing that a public interface says.
struct InterfaceEntry {
    /// The declaration in one line, with the types around it.
    let text: String

    /// Whether it says what a type is, instead of declaring something.
    var isConformance = false
}
