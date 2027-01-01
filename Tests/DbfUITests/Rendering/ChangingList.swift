import Observation
import SwiftUI

@testable import DbfUI

/// The list of a carousel with one picture at a time, whose pictures an app changes.
struct ChangingList: View {
    /// A picture.
    @MainActor
    struct Picture: Identifiable {
        /// What tells it apart from the others.
        nonisolated let id: Int

        /// Its place on the page.
        let place = Place()
    }

    /// What the app shows.
    @MainActor
    @Observable
    final class Model {
        /// The pictures from the first to the last.
        private(set) var pictures = (1...5).map { Picture(id: $0) }

        /// The picture in front, first the second one.
        var front = ItemInFront<Subview.ID>()

        /// Takes away pictures or adds new ones.
        ///
        /// - Parameter ids: The pictures that the app shows from now on.
        func show(_ ids: [Int]) {
            pictures = ids.map { id in pictures.first { $0.id == id } ?? Picture(id: id) }
        }
    }

    /// The window of a small phone.
    private static let room = CarouselRoom(width: 320, windowHeight: 640, textScale: 1)

    /// What the app shows.
    @Bindable var model: Model

    /// All pictures.
    private var pictures: some View {
        ForEach(model.pictures) { Color.blue.frame(height: 180).marked(as: $0.place) }
    }

    /// The list, which people have moved on by one picture.
    var body: some View {
        Group(subviews: pictures) { views in
            CarouselList(
                items: views.map { CarouselItem(view: $0, description: "") },
                arrangement: CarouselPlan(itemCount: views.count).arrangement(in: Self.room),
                roomForShadows: 0,
                front: $model.front
            )
            .onAppear { model.front.id = views[1].id }
        }
    }
}
