/// A page of the manual, which describes interfaces in code samples.
public struct ManualPage {
    /// The heading above everything about SwiftUI on a page about a component.
    private static let heading = "\n## Schnittstelle: SwiftUI\n"

    /// What the page says about SwiftUI.
    private let text: Substring

    /// Reads a page about a component, which has a section for each platform.
    ///
    /// - Parameter markdown: The content of its file.
    public init(aboutComponent markdown: String) {
        let rest = markdown.split(separator: Self.heading, maxSplits: 1).dropFirst().first ?? ""
        text = rest.split(separator: "\n## ", maxSplits: 1).first ?? ""
    }

    /// Reads a page about apps for iOS, on which everything is about SwiftUI.
    ///
    /// - Parameter markdown: The content of its file.
    public init(aboutApps markdown: String) {
        text = markdown[...]
    }

    /// The code samples in Swift.
    public var samples: [String] {
        text.matches(of: /```swift\n(.+?)\n```/.dotMatchesNewlines()).map { String($0.output.1) }
    }
}
