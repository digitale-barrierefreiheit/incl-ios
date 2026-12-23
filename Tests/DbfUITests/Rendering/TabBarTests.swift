import CoreGraphics
import DbfDesign
import SwiftUI
import Testing
import UIKit

@testable import DbfUI

/// In the tab bar, people read the names of all areas and see in which one they are.
@MainActor
struct TabBarTests {
    /// The symbol of the current area is cut out of a square with round corners.
    ///
    /// - Throws: An error if there is no picture.
    @Test func cutsTheSymbolOutOfASquare() throws {
        let symbol = try #require(UIImage(dbf: .date)).filled
        let picture = try #require(Picture(of: Image(uiImage: symbol)))
        let (corner, edge) = (CGPoint(x: 1, y: 1), CGPoint(x: 1, y: 14))
        let (line, paper) = (CGPoint(x: 14, y: 13), CGPoint(x: 14, y: 18))
        #expect(!picture.isDrawn(at: corner))
        #expect(picture.isDrawn(at: edge))
        #expect(!picture.isDrawn(at: line))
        #expect(picture.isDrawn(at: paper))
    }

    /// Only the current area has a filled symbol, which is a little larger than the others.
    ///
    /// - Throws: An error if there is no tab bar.
    @Test func fillsTheSymbolOfTheCurrentArea() throws {
        let symbols = try tabBar(showing: 2).items?.compactMap(\.image?.size.width) ?? []
        #expect(symbols.count == 3)
        #expect(symbols.max() == symbols.dropFirst().first)
        #expect(symbols.first == symbols.last)
        #expect(symbols.first != symbols.max())
    }

    /// The tab bar shows the other areas in a color that people can read, if the system does not.
    ///
    /// - Throws: An error if there is no tab bar.
    @Test func colorsTheOtherAreas() throws {
        let light = UITraitCollection(userInterfaceStyle: .light)
        let color = try tabBar(showing: 1).unselectedItemTintColor?.resolvedColor(with: light)
        if #available(iOS 26, *) {
            #expect(color == nil)
        } else {
            #expect(color == UIColor(.textMuted).resolvedColor(with: light))
        }
    }

    /// Finds the tab bar of an app with three areas in the window of a phone.
    ///
    /// - Parameter area: The number of the current area.
    /// - Returns: The tab bar of the system.
    /// - Throws: An error if there is none.
    private func tabBar(showing area: Int) throws -> UITabBar {
        let navigation = DbfNavigation(
            selection: .constant(area),
            destinations: [
                .init(1, "Start", icon: .home), .init(2, "Termine", icon: .date),
                .init(3, "Kontakt", icon: .mail),
            ]
        ) { _ in Color.clear }
        let window = UIWindow(frame: CGRect(x: 0, y: 0, width: 320, height: 640))
        window.rootViewController = UIHostingController(rootView: navigation)
        window.isHidden = false
        window.layoutIfNeeded()
        return try #require(Self.tabBar(in: window))
    }

    /// Finds the tab bar in a view.
    ///
    /// - Parameter view: The view that contains it somewhere.
    /// - Returns: The tab bar, or nothing if there is none.
    private static func tabBar(in view: UIView) -> UITabBar? {
        view as? UITabBar ?? view.subviews.lazy.compactMap { tabBar(in: $0) }.first
    }
}
