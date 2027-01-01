import DbfDesign
import Observation
import SwiftUI
import Testing
import UIKit

@testable import DbfUI

/// People can read how much waits in an area, and nobody takes the number for a warning.
@MainActor
struct AreaNumberTests {
    /// Somebody who uses an app.
    @Observable
    @MainActor
    final class Member {
        /// Whether they have signed in, which gives them one more area.
        var isSignedIn = false
    }

    /// The colors of a device in light mode.
    private static let light = UITraitCollection(userInterfaceStyle: .light)

    /// The areas that everybody sees.
    fileprivate static let areas: [DbfDestination<Int>] = [
        .init(1, "Start", icon: .home), .init(2, "Termine", icon: .date),
    ]

    /// The area in which something waits.
    fileprivate static let messages = DbfDestination(
        3,
        "Nachrichten",
        icon: .mail,
        count: 3,
        countLabel: "3 neue"
    )

    /// The number at a symbol stands on yellow, or on dark blue if the app wants it quiet, and not on the red
    /// of the system.
    ///
    /// - Parameters:
    ///   - isQuiet: Whether the app wants quiet numbers.
    ///   - dot: The color behind the number.
    ///   - number: The color of the number, whether people see the area now or another one.
    /// - Throws: An error if there is no tab bar.
    @Test(arguments: [(false, DbfColorRole.accent, DbfColorRole.onAccent), (true, .heading, .background)])
    func standsOnItsOwnColor(isQuiet: Bool, dot: DbfColorRole, number: DbfColorRole) throws {
        let navigation = DbfNavigation(
            selection: .constant(1),
            destinations: Self.areas + [Self.messages],
            areCountsQuiet: isQuiet
        ) { _ in Color.clear }
        let bar = try #require(OpenApp(navigation).tabBar().items)
        #expect(bar.map(\.badgeValue) == [nil, nil, "3"])
        for area in bar { try expect(number, on: dot, at: area) }
    }

    /// An area that appears only after somebody has signed in has the same colors as the others.
    ///
    /// - Throws: An error if the test ends too early, or if there is no tab bar.
    @Test func hasItsColorsAtANewArea() async throws {
        let member = Member()
        let app = OpenApp(MemberAreas(member: member))
        member.isSignedIn = true
        try await Task.sleep(for: .seconds(1))
        let bar = try #require(app.tabBar().items)
        #expect(bar.map(\.badgeValue) == [nil, nil, "3"])
        for area in bar { try expect(.onAccent, on: .accent, at: area) }
    }

    /// An area that takes the place of another one has the same colors as the others, although there are no
    /// more areas than before.
    ///
    /// - Throws: An error if the test ends too early, or if there is no tab bar.
    @Test func hasItsColorsAtAnotherArea() async throws {
        let member = Member()
        let app = OpenApp(MemberAreas(member: member, areaForGuests: .init(4, "Anmelden", icon: .protected)))
        #expect(try #require(app.tabBar().items).map(\.badgeValue) == [nil, nil, nil])
        member.isSignedIn = true
        try await Task.sleep(for: .seconds(1))
        let bar = try #require(app.tabBar().items)
        #expect(bar.map(\.badgeValue) == [nil, nil, "3"])
        for area in bar { try expect(.onAccent, on: .accent, at: area) }
    }

    /// In a wide window on an iPad, the number stands behind the name, because iOS would show it in white on
    /// red.
    ///
    /// - Throws: An error if there is no tab bar.
    @Test func standsBehindTheNameOnAnIPad() throws {
        let app = OpenApp(MemberAreas(member: .signedIn), in: .regular)
        let area = try #require(app.tabBar().items?.last)
        let isOnIPad = UIDevice.current.userInterfaceIdiom == .pad
        #expect(area.title == (isOnIPad ? "Nachrichten (3)" : "Nachrichten"))
        #expect(area.badgeValue == (isOnIPad ? nil : "3"))
    }

    /// Checks the colors of a number, whether people see its area now or another one.
    ///
    /// - Parameters:
    ///   - number: The color of the number.
    ///   - dot: The color behind it.
    ///   - area: The area in the bar.
    /// - Throws: An error if the area has no colors.
    private func expect(_ number: DbfColorRole, on dot: DbfColorRole, at area: UITabBarItem) throws {
        let background = try #require(area.badgeColor)
        #expect(background.resolvedColor(with: Self.light) == UIColor(dot).resolvedColor(with: Self.light))
        for state in [UIControl.State.normal, .selected] {
            let color = try #require(area.badgeTextAttributes(for: state)?[.foregroundColor] as? UIColor)
            #expect(color.resolvedColor(with: Self.light) == UIColor(number).resolvedColor(with: Self.light))
        }
    }
}

/// People who have signed in before.
extension AreaNumberTests.Member {
    /// Somebody who has signed in.
    fileprivate static var signedIn: AreaNumberTests.Member {
        let member = AreaNumberTests.Member()
        member.isSignedIn = true
        return member
    }
}

/// The areas of an app, of which one appears only after somebody has signed in.
private struct MemberAreas: View {
    /// Who uses the app.
    let member: AreaNumberTests.Member

    /// The area that stands in the place of this one before.
    var areaForGuests: DbfDestination<Int>?

    /// The areas in the bar.
    var body: some View {
        DbfNavigation(selection: .constant(1), destinations: AreaNumberTests.areas + ownAreas) { _ in
            Color.clear
        }
    }

    /// The areas that not everybody sees.
    private var ownAreas: [DbfDestination<Int>] {
        member.isSignedIn ? [AreaNumberTests.messages] : [areaForGuests].compactMap(\.self)
    }
}
