import SwiftUI
import Testing

@testable import DbfUI

/// The navigation knows where the system needs help to show the areas clearly.
struct TabBarLookTests {
    /// In iOS 18, the bar at the lower edge of the screen is hard to read, also on a phone that lies on its
    /// side.
    @Test func findsTheFaintBar() {
        #expect(TabBarLook(windowWidth: .compact, windowHeight: .regular, hasGlass: false) == .faint)
        #expect(TabBarLook(windowWidth: .regular, windowHeight: .compact, hasGlass: false) == .faint)
    }

    /// The bar at the upper edge of an iPad has always been clear.
    @Test func trustsTheBarOfAnIPad() {
        #expect(TabBarLook(windowWidth: .regular, windowHeight: .regular, hasGlass: false) == .clear)
    }

    /// Since iOS 26, every bar is clear.
    ///
    /// - Parameter windowWidth: Whether the window is narrow or wide.
    @Test(arguments: [UserInterfaceSizeClass.compact, .regular])
    func trustsNewerSystems(windowWidth: UserInterfaceSizeClass) {
        #expect(TabBarLook(windowWidth: windowWidth, windowHeight: .regular, hasGlass: true) == .clear)
    }
}
