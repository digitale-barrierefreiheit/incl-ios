import Testing

@testable import PublicInterface

/// The manual describes the library on pages about components and on one about apps.
struct ManualPageTests {
    /// A page with a section for Compose, one for SwiftUI and one about tokens.
    private static let markdown = """
        ## Schnittstelle: Compose

        ```kotlin
        DbfButton()
        ```

        ## Schnittstelle: SwiftUI

        ```swift
        DbfButton("Senden") {}

        DbfButton("Drucken") {}
        ```

        Text.

        ```swift
        public struct DbfButton {}
        ```

        ## Verwendete Design-Tokens

        ```swift
        DbfTokens.Sizes.space4
        ```
        """

    /// On a page about a component, only the samples in the section for SwiftUI count.
    @Test func findsSamplesForSwiftUI() {
        let calls = "DbfButton(\"Senden\") {}\n\nDbfButton(\"Drucken\") {}"
        let page = ManualPage(aboutComponent: "\n" + Self.markdown)
        #expect(page.samples == [calls, "public struct DbfButton {}"])
    }

    /// A page about something else has no samples.
    @Test func hasNoSamplesWithoutTheSection() {
        #expect(ManualPage(aboutComponent: "# Farben\n\n```swift\nlet a = 1\n```\n").samples.isEmpty)
    }

    /// On a page about apps, all samples in Swift count.
    @Test func findsAllSamplesOnAPageAboutApps() {
        #expect(ManualPage(aboutApps: "# iOS-Apps\n\n```swift\nlet a = 1\n```\n").samples == ["let a = 1"])
    }
}
