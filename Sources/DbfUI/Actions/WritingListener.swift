import Combine
import UIKit

/// Hears when people go into a field, and each letter that they write.
@MainActor
final class WritingListener {
    /// The way of people through the fields.
    private var walk = FieldWalk()

    /// Hears the news as long as the listener exists.
    private var subscription: AnyCancellable?

    /// Begins to listen.
    ///
    /// A field that closes when people send a form may also change its text, because the system corrects the
    /// last word. The listener therefore looks a moment later, when nobody is in the field any more.
    ///
    /// - Parameter onWriting: What happens when people write.
    init(onWriting: @escaping @MainActor () -> Void) {
        subscription = FieldStep.news.receive(on: DispatchQueue.main).sink { [weak self] news in
            if self?.hearsPeople(in: news) == true { onWriting() }
        }
    }

    /// Tells whether people have gone on to something else.
    ///
    /// - Parameter news: What the system tells about a field.
    /// - Returns: Whether they have, and are still in the field.
    private func hearsPeople(in news: Notification) -> Bool {
        guard let step = FieldStep(news.name), let field = news.object as? UIView else { return false }
        let goesOn = walk.goesOn(with: step, in: field, isCovered: field.isCovered, at: .now)
        return goesOn && field.isFirstResponder
    }
}
