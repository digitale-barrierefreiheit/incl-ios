import DbfUI
import SwiftUI

/// Buttons of which one is chosen.
struct SegmentedButtonPage: View {
    /// The examples.
    var body: some View {
        ExamplePage {
            Example("Zwei Ansichten", name: "segmented-button-views") { ViewSwitcher() }
            Example("Gleich breite Segmente", name: "segmented-button-equal-width") { PeriodSwitcher() }
            Example("In einem Formular", name: "segmented-button-question") { ReplyQuestion() }
        }
    }
}
