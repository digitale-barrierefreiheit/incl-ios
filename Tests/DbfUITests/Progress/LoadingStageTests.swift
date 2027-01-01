import Foundation
import Testing

@testable import DbfUI

/// A loading sign shows itself late, and says more as soon as its ring stands still.
struct LoadingStageTests {
    /// Nobody sees a sign in the first second, because it would only flash.
    ///
    /// Then its ring turns for five seconds.
    @Test func givesEachStageItsTime() {
        #expect(LoadingStage.allCases.map(\.duration) == [.seconds(1), .seconds(5), nil])
    }

    /// The sentence goes on when the ring stops, so that nobody thinks that the app hangs.
    @Test func saysThatItTakesLonger() {
        let label = "Die Termine werden geladen."
        let sentences = LoadingStage.allCases.map {
            $0.sentence(about: label, whenSlow: "Das dauert länger als sonst.")
        }
        #expect(sentences == [nil, label, "\(label) Das dauert länger als sonst."])
    }
}
