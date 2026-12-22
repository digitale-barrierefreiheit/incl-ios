import DbfUI
import SwiftUI

/// The symbols by their meaning.
struct SymbolPage: View {
    /// A row for each symbol with its name in the code.
    var body: some View {
        ExamplePage {
            Example("Alle Symbole", name: "symbol-all") {
                ForEach(DbfIcon.allCases, id: \.self) { icon in
                    Label {
                        Text(verbatim: "\(icon)")
                    } icon: {
                        DbfSymbol(icon)
                    }
                }
            }
        }
    }
}
