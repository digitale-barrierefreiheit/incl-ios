import SwiftUI

/// What a disclosure learns from its surroundings.
///
/// A sheet or a popover that opens from an accordion does not belong to it. A disclosure there would
/// otherwise close the section on the page behind it.
extension EnvironmentValues {
    /// Where a disclosure stands.
    var disclosurePlace: DisclosurePlace {
        get { self[DisclosurePlaceKey.self] }
        set { self[DisclosurePlaceKey.self] = newValue }
    }

    /// The only section that is open, or nothing where several may be.
    var openSection: OpenSection? {
        get { self[OpenSectionKey.self] }
        set { self[OpenSectionKey.self] = newValue }
    }
}

/// Names where a disclosure stands.
private struct DisclosurePlaceKey: PageBoundKey {
    /// Outside of an accordion, a disclosure explains a text.
    static let defaultValue = DisclosurePlace.text
}

/// Names the only open section for the sections around it.
private struct OpenSectionKey: PageBoundKey {
    /// Outside of an accordion, a disclosure closes no other one.
    static let defaultValue: OpenSection? = nil
}
