/// A use of a component that would leave people without help.
///
/// The words say what is wrong and how to correct it.
enum Misuse: String, CaseIterable {
    /// People see that they cannot use something, but not why.
    case unexplained = "Whatever is disabled needs a `hint` or a `disabledReason` that says why."

    /// People learn how long their text may be only when it is too long.
    case limitUnexplained = "A `limit` needs a `hint` that names it."

    /// People would see a choice that they can neither leave nor confirm.
    case chosenSegmentDisabled =
        "The chosen segment is the one that is disabled. Disable another segment or all of them."

    /// One segment would look as if it did not belong to the others.
    case mixedIcons = "Either every segment of a segmented button has an `icon` or none."

    /// Only the first link of a text opens with a keyboard, with a voice or with a double tap of VoiceOver.
    case severalLinks = "A `DbfText` holds one link at most. Let the others stand alone, as a `DbfLink` each."

    /// People would take a card that points something out for a link.
    case emphasizedLink = "An emphasis card leads nowhere. Leave out its `destination` or `isEmphasized`."

    /// A single card is a link, and more than six are hard to skim.
    case cardCount = "A card list holds two to six cards."

    /// One card would look more important than the others.
    case mixedEmphasis = "Either every card of a list has `isEmphasized` or none."

    /// People would have to try out which cards open something.
    case mixedDestinations = "Either every card of a list has a `destination` or none."

    /// The frames of plain cards would form a grid of gray lines.
    case joinedPlainCards = "Only cards with `isEmphasized` can be joined."

    /// People would see another area than the app believes.
    case unknownArea =
        "The `selection` is none of the `destinations`, so people see the first one. Choose one of them."

    /// Nobody could open the list and choose something.
    case noNavigation = "A `DbfSelectionList` opens a page. Put a `NavigationStack` around its form."

    /// People who cannot see a number at a symbol would not hear that something waits.
    case countUnexplained = "A `count` needs a `countLabel` that says in words how much of what is new."

    /// People would take the button for one that stays on.
    case toolbarButtonWithoutDirection =
        "A `DbfToolbarButton` leads on or back. Round at both ends, it looks like a `DbfToggleButton`."

    /// Nobody counts many dots, and few people look at more pictures.
    case carouselCount =
        "A carousel holds three to seven items. Pictures may be up to 15 if it has `showsWords`."

    /// VoiceOver would say what another picture shows.
    case carouselContent = "The `content` of a carousel is exactly one view for each of its `items`."

    /// Picks the misuses that a component has found.
    ///
    /// - Parameter findings: Possible misuses, and whether each is there.
    /// - Returns: The ones that are there.
    static func found(_ findings: [Misuse: Bool]) -> [Misuse] {
        allCases.filter { findings[$0] == true }
    }
}
