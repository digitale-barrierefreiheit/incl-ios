import Observation

/// Counts the time while something loads.
@MainActor
@Observable
final class LoadingCourse {
    /// What people see now.
    private(set) var stage = LoadingStage.unnoticed

    /// Whether something loads.
    @ObservationIgnored private var isRunning = false

    /// What goes on from stage to stage as long as something loads, and back to the first one afterwards.
    @ObservationIgnored private var clock: Task<Void, Never>?

    /// Lets the time run while something loads, and forgets it afterwards.
    ///
    /// A stage that people have noticed stays for a moment after the end, in which VoiceOver learns of it.
    ///
    /// - Parameter isLoading: Whether something loads now.
    func follow(_ isLoading: Bool) {
        guard isLoading != isRunning else { return }
        isRunning = isLoading
        clock?.cancel()
        clock = Task { isLoading ? await goThroughStages() : startOver() }
    }

    /// Goes back to the first stage.
    private func startOver() {
        stage = .unnoticed
    }

    /// Goes on to the next stage whenever the time of one is over.
    private func goThroughStages() async {
        for next in LoadingStage.allCases where !Task.isCancelled {
            stage = next
            guard let duration = next.duration else { return }
            try? await Task.sleep(for: duration)
        }
    }
}
