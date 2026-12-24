import SwiftUI

/// The menu in which people change how they look at the components.
struct ViewingMenu: View {
    /// The settings.
    @Binding var viewing: Viewing

    /// A row for each setting.
    var body: some View {
        Menu("Darstellung", systemImage: "textformat.size") {
            Toggle("Dunkler Modus", isOn: $viewing.isDark)
            Toggle("Mehr Kontrast", isOn: $viewing.hasMoreContrast)
            Toggle("Sehr große Schrift", isOn: $viewing.isTextLarge)
            Toggle("Von rechts nach links", isOn: $viewing.isRightToLeft)
        }
    }
}
