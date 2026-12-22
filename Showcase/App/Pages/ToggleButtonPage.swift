import DbfUI
import SwiftUI

/// Buttons that stay on.
struct ToggleButtonPage: View {
    /// Whether the text is bold.
    @State private var isBold = true

    /// Whether the text is italic.
    @State private var isItalic = false

    /// The examples.
    var body: some View {
        ExamplePage {
            Example("Mit Symbol", name: "toggle-button-symbols") { VideoOptions() }
            Example("Mit Häkchen", name: "toggle-button-check-marks") {
                DbfActions {
                    DbfToggleButton("Fett", isOn: $isBold)
                    DbfToggleButton("Kursiv", isOn: $isItalic)
                }
            }
            Example("Nur Symbol", name: "toggle-button-symbol-only") {
                DbfToggleButton("Untertitel", icon: .captions, isOn: $isBold, isLabelHidden: true)
            }
            Example("Nicht verfügbar", name: "toggle-button-disabled") {
                DbfToggleButton(
                    "Audiodeskription",
                    icon: .audioDescription,
                    isOn: .constant(false),
                    hint: "Die Audiodeskription zu diesem Video entsteht noch."
                )
                .disabled(true)
            }
            Example("In einem Formular", name: "toggle-button-group") { WeekdayQuestion() }
        }
    }
}
