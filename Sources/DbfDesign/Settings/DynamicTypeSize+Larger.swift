import SwiftUI

/// The way from one text size of iOS to a larger one.
extension DynamicTypeSize {
    /// Goes on to a larger text size.
    ///
    /// - Parameter steps: How many of the twelve sizes to go on.
    /// - Returns: The larger size, or the largest one if there are not as many. Without any step, it is the
    ///   same size.
    func larger(by steps: Int) -> DynamicTypeSize {
        Self.allCases.filter { $0 > self }.prefix(max(steps, 0)).last ?? self
    }
}
