import DbfUI
import SwiftUI

/// Events that need so long that the loading sign says so.
struct SlowEvents: View {
    /// Whether the events load.
    @State private var isLoading = false

    /// Whether the events are there.
    @State private var hasEvents = false

    /// The button that loads the events, and below it the sign, in whose place they appear.
    var body: some View {
        DbfButton("Termine laden", variant: .secondary, action: load)
        DbfLoading(
            "Die Termine werden geladen.",
            isLoading: isLoading,
            loadedLabel: "Die Termine sind geladen."
        )
        if hasEvents { EventCards() }
    }

    /// Loads the events, unless they are on their way already.
    private func load() {
        guard !isLoading else { return }
        (isLoading, hasEvents) = (true, false)
        Task {
            hasEvents = await Connection.hasAnswered(after: 8)
            isLoading = false
        }
    }
}
