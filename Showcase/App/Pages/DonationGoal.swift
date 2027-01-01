import DbfUI
import SwiftUI

/// How much people have donated together for a made-up goal, shortly before it is reached and afterwards.
struct DonationGoal: View {
    /// Whether the ring of the logo shows how far the goal is, instead of a bar.
    var showsRing = false

    /// The goal at both times.
    var body: some View {
        DbfGoal(
            reached: 4_300,
            target: 5_000,
            value: "4.300\u{202F}€",
            label: "von 5.000\u{202F}€ für die Rampe am Nachbarschaftshaus",
            showsRing: showsRing
        )
        DbfGoal(
            reached: 5_350,
            target: 5_000,
            value: "5.350\u{202F}€",
            label: "Ziel erreicht: 5.000\u{202F}€ für die Rampe am Nachbarschaftshaus. Danke!",
            showsRing: showsRing
        )
    }
}
