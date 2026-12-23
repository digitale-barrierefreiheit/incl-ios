import SwiftUI

/// A sentence that helps with a button, together with the button that it belongs to.
struct ButtonHint: Equatable {
    /// What stands on the button.
    let title: LocalizedStringKey

    /// The sentence.
    let text: LocalizedStringKey
}
