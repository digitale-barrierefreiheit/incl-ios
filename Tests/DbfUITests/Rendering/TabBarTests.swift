import CoreGraphics
import DbfDesign
import SwiftUI
import Testing
import UIKit

@testable import DbfUI

/// In a faint tab bar, people read all areas and see in which one they are.
@MainActor
struct TabBarTests {
    /// The symbol of the current area is cut out of a surface with round ends.
    ///
    /// - Throws: An error if there is no picture.
    @Test func cutsTheSymbolOutOfItsSurface() throws {
        let symbol = try #require(UIImage(dbf: .date)).onSurface()
        let picture = try #require(Picture(of: Image(uiImage: symbol)))
        let (corner, end) = (CGPoint(x: 1, y: 1), CGPoint(x: 6, y: 14))
        let (line, paper) = (CGPoint(x: 24, y: 13), CGPoint(x: 24, y: 18))
        #expect(!picture.isDrawn(at: corner))
        #expect(picture.isDrawn(at: end))
        #expect(!picture.isDrawn(at: line))
        #expect(picture.isDrawn(at: paper))
    }

    /// The tab bar shows the other areas in a color that people can read, if the system does not.
    ///
    /// - Throws: An error if there is no tab bar.
    @Test func colorsTheOtherAreas() throws {
        let navigation = DbfNavigation(
            selection: .constant(1),
            destinations: [.init(1, "Start", icon: .home), .init(2, "Termine", icon: .date)]
        ) { _ in Color.clear }
        let window = UIWindow(frame: CGRect(x: 0, y: 0, width: 320, height: 640))
        window.rootViewController = UIHostingController(rootView: navigation)
        window.isHidden = false
        window.layoutIfNeeded()
        let tabBar = try #require(Self.tabBar(in: window))
        if #available(iOS 26, *) {
            #expect(tabBar.unselectedItemTintColor == nil)
        } else {
            let light = UITraitCollection(userInterfaceStyle: .light)
            let color = tabBar.unselectedItemTintColor?.resolvedColor(with: light)
            #expect(color == UIColor.otherArea.resolvedColor(with: light))
        }
    }

    /// Finds the tab bar of the system.
    ///
    /// - Parameter view: The view that contains it somewhere.
    /// - Returns: The tab bar, or nothing if there is none.
    private static func tabBar(in view: UIView) -> UITabBar? {
        view as? UITabBar ?? view.subviews.lazy.compactMap { tabBar(in: $0) }.first
    }
}
