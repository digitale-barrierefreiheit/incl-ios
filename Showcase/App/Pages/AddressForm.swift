import DbfUI
import SwiftUI

/// A short form with one section.
struct AddressForm: View {
    /// The street in which this person lives, and the number of the house.
    @State private var street = ""

    /// The town in which this person lives.
    @State private var town = ""

    /// The fields that belong together, and below them the button.
    var body: some View {
        DbfForm {
            DbfFormSection("Anschrift (Pflichtangaben)") {
                DbfTextField("Straße und Hausnummer", text: $street)
                    .textContentType(.fullStreetAddress)
                DbfTextField("Ort", text: $town)
                    .textContentType(.addressCity)
            }
            DbfButton("Anmeldung absenden") {}
        }
    }
}
