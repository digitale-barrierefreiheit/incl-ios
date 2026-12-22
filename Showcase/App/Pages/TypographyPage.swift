import DbfUI
import SwiftUI

/// The styles of texts.
struct TypographyPage: View {
    /// A line in each style.
    var body: some View {
        ExamplePage {
            Example("Alle Textstile", name: "typography-styles") {
                ForEach(DbfTextStyle.allCases, id: \.self) { style in
                    VStack(alignment: .leading) {
                        Text("Barrierefrei für alle, 1 I l").dbfTextStyle(style)
                        Text(verbatim: "\(style)").dbfTextStyle(.small).foregroundStyle(.dbf(.textMuted))
                    }
                }
            }
        }
    }
}
