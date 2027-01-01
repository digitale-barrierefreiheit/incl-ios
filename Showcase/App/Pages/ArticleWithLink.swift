import DbfUI
import SwiftUI

/// An article into which somebody puts a link, with a small task of its own for the address.
struct ArticleWithLink: View {
    /// The address that the link leads to.
    @State private var address = ""

    /// Whether the task is open.
    @State private var isLinking = false

    /// The article, and below it the button that opens the task.
    ///
    /// What somebody has written stays, also if they close the task without the button.
    var body: some View {
        Text("Zeig das Video danach jemandem, der es noch nicht kennt.")
        DbfButton("Link einfügen", variant: .secondary) { isLinking = true }
            .sheet(isPresented: $isLinking) { LinkTask(address: $address) }
    }
}
