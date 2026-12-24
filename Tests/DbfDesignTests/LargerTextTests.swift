import SwiftUI
import Testing

@testable import DbfDesign

/// An app can offer larger text in its own settings, which adds to what people have set on their device.
struct LargerTextTests {
    /// Every step leads to the next text size of iOS, from whichever size the device has.
    @Test func goesOnFromTheSizeOfTheDevice() {
        #expect(DynamicTypeSize.large.larger(by: 1) == .xLarge)
        #expect(DynamicTypeSize.large.larger(by: 6) == .accessibility3)
        #expect(DynamicTypeSize.accessibility1.larger(by: 2) == .accessibility3)
    }

    /// Whoever has chosen the largest text already sees it in the app too.
    @Test func endsAtTheLargestSize() {
        #expect(DynamicTypeSize.accessibility4.larger(by: 3) == .accessibility5)
        #expect(DynamicTypeSize.accessibility5.larger(by: 1) == .accessibility5)
    }

    /// Without a wish, and also after a mistake of the app, the text is as large as on the device.
    ///
    /// - Parameter textSize: The text size of the device.
    @Test(arguments: DynamicTypeSize.allCases)
    func neverShrinks(textSize: DynamicTypeSize) {
        #expect(textSize.larger(by: 0) == textSize)
        #expect(textSize.larger(by: -2) == textSize)
    }
}
