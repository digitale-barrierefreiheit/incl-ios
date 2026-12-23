import DbfDesign
import SwiftUI
import Testing
import UIKit

/// An app can offer more contrast in its own settings.
@MainActor
struct MoreContrastTests {
    /// What the views of the app hear of the wish.
    private let memory = Witness<Appearance>.Memory()

    /// Every view of the app learns whether people have asked the app for more contrast.
    ///
    /// - Parameter isOn: Whether they have.
    @Test(arguments: [true, false])
    func reachesEveryView(isOn: Bool) {
        let window = UIWindow(frame: CGRect(x: 0, y: 0, width: 320, height: 640))
        window.rootViewController = UIHostingController(rootView: app(withMoreContrast: isOn))
        window.isHidden = false
        window.layoutIfNeeded()
        #expect(memory.value?.hasMoreContrast == isOn)
    }

    /// The choice takes effect at once, in both directions.
    @Test func followsEveryChange() {
        let controller = UIHostingController(rootView: app(withMoreContrast: false))
        let window = UIWindow(frame: CGRect(x: 0, y: 0, width: 320, height: 640))
        window.rootViewController = controller
        window.isHidden = false
        for isOn in [true, false] {
            controller.rootView = app(withMoreContrast: isOn)
            window.layoutIfNeeded()
            #expect(memory.value?.hasMoreContrast == isOn)
        }
    }

    /// What the system draws takes the color of links, the stronger one also where iOS 18 overlooks the wish.
    ///
    /// It does so in sheets, and in an app that starts with more contrast.
    ///
    /// - Parameter appearance: Light or dark mode, with or without more contrast.
    @Test(arguments: Appearance.allCases)
    func colorsWhatTheSystemDraws(in appearance: Appearance) {
        let window = UIWindow(frame: CGRect(x: 0, y: 0, width: 320, height: 640))
        let app = app(withMoreContrast: appearance.hasMoreContrast)
        window.rootViewController = UIHostingController(rootView: app)
        window.isHidden = false
        window.layoutIfNeeded()
        let sheet = UITraitCollection(userInterfaceStyle: appearance.isDark ? .dark : .light)
        let link = UIColor(DbfColorRole.link.color(on: .page, in: appearance))
        #expect(window.tintColor?.resolvedColor(with: sheet) == link.resolvedColor(with: sheet))
    }

    /// Creates an app that remembers its appearance.
    ///
    /// - Parameter isOn: Whether people have asked it for more contrast.
    /// - Returns: The root view of the app.
    private func app(withMoreContrast isOn: Bool) -> some View {
        Witness(of: \.appearance, memory: memory).dbfMoreContrast(isOn)
    }
}
