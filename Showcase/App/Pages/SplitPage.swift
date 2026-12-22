import DbfUI
import SwiftUI

/// Two columns.
struct SplitPage: View {
    /// The examples.
    var body: some View {
        ExamplePage {
            Example("Überschrift und Text", name: "split-columns") {
                DbfSplit {
                    DbfHeading("Unsere Arbeit", level: .h2)
                } main: {
                    Text(
                        """
                        Wir schaffen Bewusstsein für digitale Barrieren: durch Veranstaltungen, \
                        Publikationen und öffentlichkeitswirksame Aktionen.
                        """
                    )
                    Text(
                        """
                        Wir unterstützen Verwaltungen, Bildungseinrichtungen und Initiativen auf \
                        ihrem Weg zu mehr Barrierefreiheit. Unabhängig und gemeinnützig.
                        """
                    )
                }
            }
        }
    }
}
