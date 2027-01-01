import DbfUI
import SwiftUI

/// Signs that something still goes on, or how far it is.
struct ProgressPage: View {
    /// The examples.
    var body: some View {
        ExamplePage {
            Example("Ladezeichen", name: "progress-loading", timeToRest: .seconds(7)) {
                DbfLoading("Die Termine werden geladen.", isLoading: true)
            }
            Example("Balken", name: "progress-bar") {
                DbfProgress(
                    "Protokoll.pdf wird hochgeladen",
                    isRunning: true,
                    value: 12,
                    total: 20,
                    valueText: "12 von 20\u{202F}MB",
                    onCancel: {},
                    content: {}
                )
            }
            Example("Ziel mit Balken", name: "progress-goal") { DonationGoal() }
            Example("Ziel mit Ring", name: "progress-goal-ring") { DonationGoal(showsRing: true) }
            Example("Termine, die lange laden", name: "progress-events") { SlowEvents() }
            Example("Dateien hochladen und abbrechen", name: "progress-upload") { FileUpload() }
        }
    }
}
