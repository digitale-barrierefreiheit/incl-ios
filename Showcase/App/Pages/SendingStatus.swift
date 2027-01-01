import SwiftUI

/// Says below a button what happens while its action goes on.
///
/// As soon as the ring on the button stands still, the text says that it takes longer than usual. Otherwise
/// people would think that the app hangs.
struct SendingStatus: View {
    /// How long the ring on the button turns.
    private static let timeInMotion = Duration.seconds(5)

    /// Whether it takes longer than usual.
    @State private var isSlow = false

    /// What happens now.
    var body: some View {
        Text(isSlow ? "Der Antrag wird gesendet. Das dauert länger als sonst." : "Der Antrag wird gesendet.")
            .task { isSlow = (try? await Task.sleep(for: Self.timeInMotion)) != nil }
    }
}
