import DbfUI
import SwiftUI

/// The question in which federal state somebody lives.
struct FederalStateQuestion: View {
    /// The federal states of Germany.
    private static let federalStates = [
        "Baden-Württemberg", "Bayern", "Berlin", "Brandenburg", "Bremen", "Hamburg", "Hessen",
        "Mecklenburg-Vorpommern", "Niedersachsen", "Nordrhein-Westfalen", "Rheinland-Pfalz", "Saarland",
        "Sachsen", "Sachsen-Anhalt", "Schleswig-Holstein", "Thüringen",
    ]

    /// The answer, if there is one.
    @Binding var federalState: String?

    /// What helps to answer.
    var hint: LocalizedStringKey?

    /// What is wrong with the answer, if anything.
    var error: String?

    /// The question and its answers.
    var body: some View {
        DbfDropdown(
            "In welchem Bundesland wohnst du?",
            selection: $federalState,
            options: Self.federalStates.map { .init($0, LocalizedStringKey($0)) },
            hint: hint,
            error: error
        )
    }
}
