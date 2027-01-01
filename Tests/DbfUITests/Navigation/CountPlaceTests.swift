import SwiftUI
import Testing

@testable import DbfUI

/// People can read how much waits in an area, wherever its name stands.
struct CountPlaceTests {
    /// The number stands behind the name only where iOS shows the areas at the upper edge.
    ///
    /// - Parameters:
    ///   - isOnIPad: Whether the app runs on an iPad.
    ///   - windowWidth: Whether the window is narrow or wide.
    ///   - place: Where the number stands.
    @Test(arguments: [
        (false, UserInterfaceSizeClass.compact, CountPlace.atSymbol),
        (false, .regular, .atSymbol),
        (true, .compact, .atSymbol),
        (true, .regular, .behindName),
    ])
    func dependsOnTheBar(isOnIPad: Bool, windowWidth: UserInterfaceSizeClass, place: CountPlace) {
        #expect(CountPlace(isOnIPad: isOnIPad, windowWidth: windowWidth) == place)
    }
}
