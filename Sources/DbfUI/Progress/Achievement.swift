/// How much of something is done.
struct Achievement: Equatable {
    /// How many segments the ring of the logo has.
    private static let segments = DbfTokens.Ring.filledFrom.count - 1

    /// How much is done.
    let done: Double

    /// How much there is to do, or zero as long as nobody knows it.
    let total: Double

    /// The part of the whole that is done, from 0 to 1.
    var share: Double {
        part(of: 1)
    }

    /// Whether nothing is left, as far as anybody knows.
    var isComplete: Bool {
        total > 0 && done >= total
    }

    /// How many segments of the ring are full.
    ///
    /// Only what is reached completely counts, so that the last one is full only with the whole ring.
    var fullSegments: Int {
        Int(part(of: Double(Self.segments)))
    }

    /// Finds the part of something that stands for what is done.
    ///
    /// - Parameter whole: What stands for everything.
    /// - Returns: The part, which is never larger than the whole. It is nothing if nobody knows how much is
    ///   done, or of how much.
    private func part(of whole: Double) -> Double {
        guard done.isFinite, total > 0 else { return 0 }
        return min(max(done * whole / total, 0), whole)
    }
}
