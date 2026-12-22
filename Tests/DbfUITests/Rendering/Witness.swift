import SwiftUI

/// A view that remembers what its surroundings tell it.
struct Witness<Value>: View {
    /// What a view remembers.
    @MainActor
    final class Memory {
        /// What the surroundings have told last.
        var value: Value?
    }

    /// Where the view writes down what it hears.
    private let memory: Memory

    /// What the surroundings tell.
    @Environment private var value: Value

    /// Creates a witness.
    ///
    /// - Parameters:
    ///   - keyPath: What the surroundings are asked for.
    ///   - memory: Where the view writes down what it hears.
    init(of keyPath: KeyPath<EnvironmentValues, Value>, memory: Memory) {
        self.memory = memory
        _value = Environment(keyPath)
    }

    /// A small surface.
    var body: some View {
        memory.value = value
        return Color.clear.frame(width: 1, height: 1)
    }
}
