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
    /// VoiceOver says which one it is.
    public var body: some View {
        TabView(selection: $selection[orFirstOf: areas]) {
            ForEach(destinations, id: \.value) { destination in
                Tab(value: destination.value) {
                    content(destination.value).background { if look == .faint { ReadableTabBar() } }
                } label: {
                    Label {
                        Text(destination.label)
                    } icon: {
                        Image(dbf: destination.icon, isOnSurface: needsSurface(destination.value))
                    }
                }
            }
        }
        .tabViewStyle(.sidebarAdaptable)
        .tint(DbfColorRole.link.resolve(in: environment))
        .warnsDevelopers(about: Misuse.found([.unknownArea: !areas.contains(selection)]))
    }

    /// Whether the symbol of an area stands on a surface, because it is the current one in a faint bar.
    ///
    /// - Parameter area: What the app calls the area.
    /// - Returns: Whether the symbol needs a surface.
    private func needsSurface(_ area: Value) -> Bool {
        look == .faint && area == selection[orFirstOf: areas]
    }

    /// How well the system shows the areas in this window.
    private var look: TabBarLook {
        TabBarLook(
            windowWidth: environment.horizontalSizeClass,
            windowHeight: environment.verticalSizeClass,
            hasGlass: hasGlass
        )
    }

    /// Whether the system draws its bars with Liquid Glass.
    private var hasGlass: Bool {
        if #available(iOS 26, *) { true } else { false }
    }

    /// What the app calls the areas, in their order.
    private var areas: [Value] { destinations.map(\.value) }
}
