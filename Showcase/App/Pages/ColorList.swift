import DbfUI
import SwiftUI

/// Every color with its name in the code.
struct ColorList: View {
    /// A row for each role.
    var body: some View {
        VStack(alignment: .leading, spacing: DbfTokens.Sizes.space2) {
            ForEach(DbfColorRole.allCases, id: \.self) { role in
                HStack(spacing: DbfTokens.Sizes.space3) {
                    Rectangle()
                        .fill(.dbf(role))
                        .strokeBorder(.dbf(.borderControl))
                        .frame(width: DbfTokens.Sizes.targetIos, height: DbfTokens.Sizes.space6)
                    Text(verbatim: "\(role)").dbfTextStyle(.small)
                }
            }
        }
        .padding(DbfTokens.Sizes.space4)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
