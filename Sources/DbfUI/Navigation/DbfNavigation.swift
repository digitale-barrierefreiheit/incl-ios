import SwiftUI

/// The three to five areas of an app, which people reach from everywhere.
///
/// ```swift
/// DbfNavigation(
///     selection: $model.area,
///     destinations: [
///         .init(.home, "Start", icon: .home),
///         .init(.events, "Termine", icon: .date),
///         .init(.contact, "Kontakt", icon: .mail),
///     ]
/// ) { area in
///     AreaView(area)
/// }
/// ```
///
/// On an iPhone, the areas stand at the lower edge of the screen. On an iPad, they stand at the upper one,
/// and people can turn them into a sidebar.
public struct DbfNavigation<Value: Hashable, Content: View>: View {
    /// The area that people see.
    @Binding private var selection: Value

    /// The areas in their order.
    private let destinations: [DbfDestination<Value>]

    /// What an area shows.
    private let content: (Value) -> Content

    /// The surroundings, which decide the color of the chosen area.
    @Environment(\.self) private var environment

    /// Creates the navigation of an app.
    ///
    /// - Parameters:
    ///   - selection: The area that people see. If it is none of the destinations, they see the first one.
    ///   - destinations: Three to five areas, the most important one first. iOS hides further ones.
    ///   - content: What an area shows.
    public init(
        selection: Binding<Value>,
        destinations: [DbfDestination<Value>],
        @ViewBuilder content: @escaping (Value) -> Content
    ) {
        _selection = selection
        self.destinations = destinations
        self.content = content
    }

    /// The bar or sidebar of the system, and the chosen area.
    ///
    /// VoiceOver says which one it is. Only its name in the bar takes the color of links. The page keeps the
    /// accent color of the app, so that the system draws its controls as usual.
    public var body: some View {
        TabView(selection: $selection[orFirstOf: areas]) {
            ForEach(destinations, id: \.value) { destination in
                Tab(value: destination.value) {
                    content(destination.value)
                        .tint(nil)
                        .background {
                            if #unavailable(iOS 26) { ReadableTabBar() }
                        }
                } label: {
                    Label {
                        Text(destination.label)
                    } icon: {
                        Image(ofArea: destination.icon, isCurrent: destination.value == currentArea)
                    }
                }
            }
        }
        .tabViewStyle(.sidebarAdaptable)
        .tint(DbfColorRole.link.resolve(in: environment))
        .warnsDevelopers(about: Misuse.found([.unknownArea: !areas.contains(selection)]))
    }

    /// The area that people see, by the name that the app gives it.
    private var currentArea: Value { selection[orFirstOf: areas] }

    /// What the app calls the areas, in their order.
    private var areas: [Value] { destinations.map(\.value) }
}
