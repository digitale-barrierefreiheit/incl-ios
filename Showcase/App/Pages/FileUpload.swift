import DbfUI
import SwiftUI

/// Files that go away one after the other, until all are gone or somebody stops it.
struct FileUpload: View {
    /// How many files somebody uploads.
    private static let files = 8

    /// Whether files go away now.
    @State private var isRunning = false

    /// How many files have arrived.
    @State private var arrived = 0

    /// The bar, or in its place what has become of the files and the button that uploads them.
    var body: some View {
        DbfProgress(
            "Deine Dateien werden hochgeladen",
            isRunning: isRunning,
            value: Double(arrived),
            total: Double(Self.files),
            valueText: "\(arrived) von \(Self.files) Dateien",
            doneLabel: "Deine Dateien sind hochgeladen.",
            onCancel: { isRunning = false },
            content: {
                if arrived > 0 { Text("\(arrived) von \(Self.files) Dateien sind hochgeladen.") }
                DbfButton("Dateien hochladen", variant: .secondary, action: start)
            }
        )
        .task(id: isRunning, upload)
    }

    /// Begins with the first file.
    private func start() {
        (arrived, isRunning) = (0, true)
    }

    /// Lets one file after the other arrive, as long as nobody stops it.
    private func upload() async {
        while isRunning, await Connection.hasAnswered() {
            arrived += 1
            isRunning = arrived < Self.files
        }
    }
}
