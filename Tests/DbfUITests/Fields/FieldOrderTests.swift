import CoreGraphics
import Testing

@testable import DbfUI

/// People come to the fields of a form line by line, as they read them.
struct FieldOrderTests {
    /// A field at the left edge.
    private let left = CGRect(x: 0, y: 100, width: 80, height: 44)

    /// A field on its right, which begins a little higher.
    private let right = CGRect(x: 96, y: 90, width: 200, height: 54)

    /// A field below both.
    private let below = CGRect(x: 0, y: 200, width: 296, height: 44)

    /// Whatever stands higher comes first.
    @Test func comesToTheHigherFieldFirst() {
        let order = FieldOrder(direction: .leftToRight)
        #expect(order.puts(right, before: below))
        #expect(!order.puts(below, before: right))
    }

    /// Of two fields side by side, the one at the beginning of the line comes first.
    @Test func followsTheReadingDirection() {
        #expect(FieldOrder(direction: .leftToRight).puts(left, before: right))
        #expect(!FieldOrder(direction: .leftToRight).puts(right, before: left))
        #expect(FieldOrder(direction: .rightToLeft).puts(right, before: left))
        #expect(!FieldOrder(direction: .rightToLeft).puts(left, before: right))
    }

    /// A field that begins where another one ends stands below it.
    @Test func findsTheNextLineWithoutAGap() {
        let next = CGRect(x: 0, y: 144, width: 80, height: 44)
        #expect(FieldOrder(direction: .rightToLeft).puts(right, before: next))
    }
}
