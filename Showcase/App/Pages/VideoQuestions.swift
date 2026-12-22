import DbfUI
import SwiftUI

/// Questions about videos, of which the second one is answered at once.
struct VideoQuestions: View {
    /// Whether the answer to the second question is open.
    @State private var showsAudioDescription = true

    /// The questions with their answers.
    var body: some View {
        DbfAccordion {
            DbfDisclosure("Wem helfen Untertitel?") {
                Text("Untertitel helfen Menschen, die gehörlos oder schwerhörig sind.")
            }
            DbfDisclosure("Was ist eine Audiodeskription?", isExpanded: $showsAudioDescription) {
                Text(
                    """
                    Eine Stimme beschreibt in den Pausen zwischen den Dialogen, was im Bild zu \
                    sehen ist.
                    """
                )
            }
            DbfDisclosure("Was steht in einer Abschrift?") {
                Text("Eine Abschrift enthält als Text, was im Video gesagt wird und was zu sehen ist.")
            }
        }
    }
}
