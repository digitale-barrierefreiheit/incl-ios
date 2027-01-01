import DbfUI
import SwiftUI

/// Addresses in the words of controls, none of which is a link.
struct AddressLabels: View {
    /// Whether somebody else gets the invitation, too.
    @State private var needsCopy = false

    /// Whether the invitation is on its way.
    @State private var isSent = false

    /// A checkbox and a button that name an address.
    var body: some View {
        DbfForm {
            DbfCheckbox("Kopie an info@example.org", isOn: $needsCopy, legend: "Einladung")
            DbfButton("An name@example.org senden") { isSent = true }
            if isSent {
                DbfNotice(.success, title: "Die Einladung ist unterwegs.", announcement: .polite) {
                    Text("Sie kommt in den nächsten Minuten an.")
                }
            }
        }
    }
}
