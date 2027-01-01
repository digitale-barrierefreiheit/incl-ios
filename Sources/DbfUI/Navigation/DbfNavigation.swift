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
/// and people can turn them into a sidebar. If something waits in an area, its ``DbfDestination`` says how
/// much. The number then stands in a dot at the symbol, or behind the name if the areas have no symbols.
public struct DbfNavigation<Value: Hashable, Content: View>: View {
    /// The area that people see.
    @Binding private var selection: Value

    /// The areas in their order.
    private let destinations: [DbfDestination<Value>]

    /// How the numbers at the symbols look.
    private let counts: CountLook

    /// What an area shows.
    private let content: (Value) -> Content

    /// The surroundings, which decide the color of the chosen area and the place of the numbers.
    @Environment(\.self) private var environment

    /// Creates the navigation of an app.
    ///
    /// - Parameters:
    ///   - selection: The area that people see. If it is none of the destinations, they see the first one.
    ///   - destinations: Three to five areas, the most important one first. iOS hides further ones.
    ///   - areCountsQuiet: Whether the dots with numbers are dark blue instead of yellow, and white in dark
    ///     mode, because several areas nearly always have one.
    ///   - content: What an area shows.
    public init(
        selection: Binding<Value>,
        destinations: [DbfDestination<Value>],
        areCountsQuiet: Bool = false,
        @ViewBuilder content: @escaping (Value) -> Content
    ) {
        _selection = selection
        self.destinations = destinations
        counts = CountLook(isQuiet: areCountsQuiet)
        self.content = content
    }

    /// The bar or sidebar of the system, and the chosen area.
    ///
    /// VoiceOver says which one it is. Only its name in the bar takes the color of links. The page keeps the
    /// accent color of the app, so that the system draws its controls as usual. The name that VoiceOver reads
    /// already says how much waits, so the area has no value: some systems would repeat the number there, in
    /// words of their own.
    public var body: some View {
        TabView(selection: $selection[orFirstOf: areas]) {
            ForEach(destinations, id: \.value) { destination in
                Tab(value: destination.value) {
                    content(destination.value)
                        .tint(nil)
                        .background { TabBarColors(counts: counts, areas: areas) }
                } label: {
                    Label {
                        destination.name(withCount: countPlace)
                    } icon: {
                        Image(
                            ofArea: destination.icon,
                            isCurrent: destination.value == currentArea,
                            in: environment.layoutDirection
                        )
                    }
                }
                .badge(destination.dot(withCount: countPlace))
                .accessibilityLabel(destination.spokenName, isEnabled: destination.spokenCount != nil)
                .accessibilityValue(Text(verbatim: ""), isEnabled: destination.spokenCount != nil)
            }
        }
        .tabViewStyle(.sidebarAdaptable)
        .tint(DbfColorRole.link.resolve(in: environment))
        .warnsDevelopers(about: misuses)
    }

    /// Where people see how much waits in an area.
    private var countPlace: CountPlace {
        CountPlace(
            isOnIPad: UIDevice.current.userInterfaceIdiom == .pad,
            windowWidth: environment.horizontalSizeClass
        )
    }

    /// What would leave people without help.
    private var misuses: [Misuse] {
        Misuse.found([
            .unknownArea: !areas.contains(selection),
            .countUnexplained: destinations.contains(where: \.isCountUnexplained),
        ])
    }

    /// The area that people see, by the name that the app gives it.
    private var currentArea: Value { selection[orFirstOf: areas] }

    /// What the app calls the areas, in their order.
    private var areas: [Value] { destinations.map(\.value) }
}
