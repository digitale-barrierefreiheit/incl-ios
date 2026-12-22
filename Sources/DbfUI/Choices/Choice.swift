import SwiftUI

/// One of several possibilities from which people choose.
struct Choice<Value: Hashable> {
    /// What the app gets when somebody chooses this possibility.
    let value: Value

    /// The name of the possibility.
    let label: LocalizedStringKey

    /// The symbol before the name.
    var icon: DbfIcon?

    /// Whether only the symbol is visible.
    var isLabelHidden = false

    /// A sentence that helps with this possibility, or says why nobody can choose it.
    var hint: LocalizedStringKey?

    /// Whether nobody can choose this possibility now.
    var isDisabled = false
}
