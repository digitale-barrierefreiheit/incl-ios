import SwiftUI

/// Where an action leads.
///
/// The button is rounded at the end that points there.
public enum DbfButtonDirection: CaseIterable, Sendable {
    /// Onward, like almost every action: send, save, continue.
    case forward

    /// A step back.
    case backward

    /// Nowhere, such as an action that resets a filter.
    case none

    /// The rounded ends of the button.
    var roundedEnds: Edge.Set {
        switch self {
        case .forward: .trailing
        case .backward: .leading
        case .none: .horizontal
        }
    }
}
