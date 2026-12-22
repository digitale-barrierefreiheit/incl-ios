import DbfUI
import SwiftUI

/// Links to a page, to a file and to a place for members.
struct LinkList: View {
    /// The website to which the links lead.
    let website: URL

    /// The links below each other.
    var body: some View {
        VStack(alignment: .leading, spacing: DbfTokens.Sizes.space2) {
            DbfLink("Veranstaltungen", destination: website.appending(path: "veranstaltungen"))
            DbfLink(
                "Mitgliedsantrag",
                destination: website.appending(path: "files/mitgliedsantrag.pdf"),
                file: DbfFile(format: "PDF", bytes: 98_304)
            )
            DbfLink(
                "Mitgliederbereich",
                destination: website.appending(path: "mitgliederbereich"),
                isSignInRequired: true
            )
        }
    }
}
