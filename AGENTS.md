# AGENTS.md

Central instructions for AI agents working in this repository. The key words MUST, MUST NOT, SHOULD, SHOULD NOT and MAY are used as described in [RFC 2119](https://www.rfc-editor.org/rfc/rfc2119).

## Goal

This repository holds **InCL iOS** ("Inclusive Component Library for iOS"): the components and layouts of the design system of **Digitale Barrierefreiheit e.V.** for iPhone and iPad apps with SwiftUI, published as a Swift package. The association is a German non-profit (eingetragener Verein) in Nuremberg that promotes the accessibility of digital products in German-speaking regions. InCL iOS is one of three component libraries; those for Android and for Vue and Nuxt are projects of their own.

- **It does what the design system specifies.** The manual describes every component with its interface for SwiftUI; this library builds it, no more and no less.
- **It feels at home on iOS.** Components follow the Human Interface Guidelines and build on the controls of the system. Colors, typeface, shapes and symbols give them the character of the association.
- **It is easy to use.** An app adds one package and writes `import DbfUI`. What apps easily forget, the components do by themselves: names for VoiceOver, focus, target sizes, growing texts, dark mode.
- **It is accessible.** A barrier in a component is a barrier in every app that uses it, and undermines the association's credibility. Accessibility is never traded for visual design, convenience or speed.
- **It is simple.** Small parts with clear names, code that reads nearly like natural language, and tests for everything.

## The design system is the contract

The design system is the sibling checkout `../design-system`; its `AGENTS.md` describes how it works. It specifies how components look and behave, and holds the design tokens and the symbols.

- Every component has a page in `../design-system/docs/komponenten/`. The section „Schnittstelle: SwiftUI“ decides on types, parameters and how the component is built; the sections before it on variants, sizes, states, behavior, accessibility and words. The page `../design-system/docs/digital/ios.md` does the same for layouts and for everything that concerns apps as a whole. All of it is binding, also rules marked „(Vorschlag)“, although these may still change.
- Read the whole page before you build or change a component, not only its samples.
- A component MUST NOT offer anything that its page does not specify. If a page contradicts itself, leaves something open or would lead to a barrier, the page changes first, then the component. Never guess and never deviate without saying so.
- `ManualContractTests` in `Tools` compares both: whatever the manual declares exists, and whatever `DbfUI` offers is declared in the manual.
- **Colors, sizes and symbols come from there.** `Scripts/import-design-system.sh` writes `Sources/DbfDesign/Generated`, the symbols and the ring of the logo. Never change these files by hand and never write a color or a size of your own; a value that is missing is added to the tokens first.
- **The usage documentation is the manual.** It is German and has its own rules (`../design-system/AGENTS.md`, `docs/marke/sprache.md`). A change of an interface changes the page in the same task, with pictures where they show something new (see [Pictures for the manual](#pictures-for-the-manual)). Open questions for the association become a proposal in its `DECISIONS.md`.
- Others work in `../design-system` too. Look at a file right before you edit it, change only what the task needs, and never commit or push there without being asked. If a test here fails for no apparent reason, look first whether something has just changed there.
- The siblings `../incl-vue` and `../incl-android` build the same components. Look there for how they solve something; never change them.

## Language

- Code, identifiers, file names, doc comments, commit messages and the documents of this repository are English, in American spelling.
- What people see or hear in an app is German. The few words that components bring themselves, such as „(freiwillig)“ or „Fehler:“, are fixed by the manual and stand in `Sources/DbfUI/Resources/Localizable.xcstrings`. Everything else comes from the app: components MUST NOT invent texts.
- German texts in tests and in the showcase address people with "du", as the manual does, and take their words from the manual's examples.

## Tech stack

- **Swift 6** in its strict mode for concurrency, and **SwiftUI**. The library depends on no other package.
- **iOS 18 and iPadOS 18** are the oldest systems. What is newer needs `if #available`, and an equal way for the older ones.
- **Swift Package Manager** builds and publishes the library. The showcase is an Xcode project that uses the package beside it.
- **Swift Testing** for unit tests, **XCTest** for UI tests, accessibility audits and pictures.
- **swift format** and **SwiftLint** for the rules below, **swift-syntax** to read interfaces.

All tools SHOULD be at their latest stable versions; Dependabot proposes updates every Monday (`.github/dependabot.yml`). Follow Apple's documentation of the current SDK rather than memory. The code has to compile with the newest Xcode and with Xcode 26.3, which has the oldest simulators that GitHub offers.

Add a dependency to `Tools` only if Swift or Apple's frameworks cannot reasonably do the job. The library itself MUST NOT get one without the requester's approval. Install nothing system-wide: on Linux, tools run in Docker.

## Commands

| Purpose | Command | Needs |
| --- | --- | --- |
| Run all tests of the library and the showcase | `Scripts/test.sh` | macOS |
| Run them on another device and system | `Scripts/test.sh "iPhone 16" 18.6` | macOS |
| Take the pictures for the manual | `Scripts/take-screenshots.sh` | macOS |
| Check the format and the style of the code | `Scripts/lint.sh` | Swift 6.4 |
| Correct the format | `Scripts/lint.sh --fix` | Swift 6.4 |
| Compare the library with the manual, and test the tools | `swift test --package-path Tools` | Swift 6.4 |
| Bring in tokens and symbols from the design system | `Scripts/import-design-system.sh` | Swift 6.4 |

SwiftUI exists only on macOS. On Linux, run what needs only Swift in the container `swift:6.4-noble`, with the folder above this repository mounted, so that the design system is there too:

```bash
docker run --rm -u "$(id -u):$(id -g)" -e HOME=/tmp -v "$(dirname "$PWD")":/work -w /work/incl-ios \
    swift:6.4-noble swift test --package-path Tools
```

For everything else, somebody runs the scripts on a Mac, or a workflow on GitHub does (`.github/workflows/`):

- **Tests** checks every push and every pull request: code and manual on Linux, the app on an iPhone and an iPad with the newest system, and on an iPhone with the oldest one, on macOS. It takes the design system as it is published on GitHub, so a change that needs something new from there is pushed after it.
- **Screenshots** is started by hand and keeps the pictures as a download.

If a job of theirs fails, it also keeps its results and the reports about crashes.

Never claim that something works on iOS if it has only been compiled or tested on Linux.

## Project structure

```text
Package.swift           The library with its two products
Sources/
  DbfDesign/            Colors, surfaces, texts, symbols and settings, for components and for the views of apps
    Generated/          Tokens, color roles and names of symbols, written by the import
    Resources/          Inter, symbols and their licenses
  DbfUI/                Components and layouts, one folder for each domain
    Actions/            Buttons, and what the library remembers of the last action
    Badges/             Words and numbers right behind a name
    Callouts/           The look of the tips that iOS shows
    Cards/              Cards and their lists
    Carousels/          Pictures, slides and cards that people look at one after the other
    Choices/            Checkboxes, radio buttons, toggle buttons, segmented buttons and switches
    Controls/           What all controls share, such as colors, margins and hints
    Developers/         Warnings about a wrong use
    Disclosures/        Disclosures and accordions
    Fields/             Text fields, text areas and dropdowns
    Layouts/            Sections, bands, columns, forms and headings
    Links/              Links and texts with links
    Navigation/         The areas of an app, and the numbers at them
    Notices/            Notices and the error summary
    Progress/           Loading signs, how far something is, and goals
    Questions/          What fields and groups ask, with hint and error message
    Selection/          Long lists of answers on a page of their own
    Toolbars/           Toolbars and the buttons that only stand there
    Words/              The words that components bring themselves
Tests/
  DbfDesignTests/       Contrasts, texts and symbols
  DbfUITests/           Rules of the components, and their sizes in a simulator
  DbfTestSupport/       What both share
Showcase/               App that shows every component, and its UI tests
  App/Pages/            One page for each component or layout
  Shared/               The pages and what the app shows first, which its tests know too
Scripts/                Everything that people and workflows run
Tools/                  Package of its own: the import of the design system, the comparison with the manual
```

## Building a component

- A public type is called `Dbf<Name>`, has a file of its own in the folder of its domain and stands in `Sources/DbfUI/DbfUI.docc/DbfUI.md`. Everything else is internal and has no prefix.
- Interfaces follow the API Design Guidelines of Swift: the title comes first and without a label, as `LocalizedStringKey`; Boolean parameters read like a statement, such as `isLoading` or `allowsMultiple`; content comes last, as a `@ViewBuilder`. Error messages are a `String`, because apps find them at runtime.
- Build on the control of the system and style it (`ButtonStyle`, `ToggleStyle`), instead of drawing a control with gestures.
- **Rules are plain values, views only show them.** Which color belongs to which state, how a row wraps, what VoiceOver says: each is a small `struct` or `enum` that a unit test can check without a view.
- Colors are roles: `.foregroundStyle(.dbf(.text))`. A surface sets the roles for everything on it (`.dbfSurface(_:)`). Texts take their style from `.dbfTextStyle(_:)`.
- Sizes come from `DbfTokens`. What separates or surrounds words grows with them (`@ScaledMetric(relativeTo: .body)`); lines and the margins of a page do not.
- What people have set on their device comes from the environment: text size, bold text, more contrast, reduced motion, light or dark mode, direction. Ask for the room that a component has, never for the kind of device or its orientation.
- `.disabled(true)`, `.focused(_:equals:)`, `.id(_:)` and the modifiers for keyboards have to work on every component as they do on a control of the system.
- Types rule out a wrong use wherever they can. Where they cannot and people would be left without help, `Misuse` names it and `warnsDevelopers(about:)` tells the developer. An app for people stays silent.
- A button is an `ActionButton`, and any other control at which people start something stands in an `ActionStart`. The notice that answers then finds it and brings it into view. It also tells the control whether a press counts: if the first tap of a double tap has put another button in the same place, such as „Rückgängig machen“ where „Löschen“ was, the second one does not (`Press`). It does if somebody has scrolled in between (`PagePosition`): the tests of an app tap that fast on one control after the other, and each of them then stands at the lower edge of the page. Whatever in the library moves a page to an answer therefore calls `LastPress.shared.expectAnswer()` before.
- Components MUST NOT send requests, load anything or store anything.
- A new component gets a page in the showcase: a case of `Page`, a view in `App/Pages` and an `Example` for each picture of the manual. The `Exhibition` shows every example alone; there the audit and the pictures find it by themselves. What reaches from one edge of the screen to the other, such as a band, stands alone on a `Stage`. A page that scrolls by itself, such as a list, sets `EndOfExample` at its end, in a list as a section of its own, so that tests know how far to scroll and where to cut the picture.

Good examples: `DbfToggleButton` (a control with a style), `DbfTextField` (a field), `DbfRadioGroup` (a group), `DbfSplit` (a layout).

What SwiftUI does not tell you:

- `Group(subviews:)` resolves its parts in the environment that it stands in itself. What the parts need goes outside of it.
- A `scrollTargetLayout()` inside another one is ignored. In a form, every field has one of its own.
- A `ScrollViewReader` also scrolls the page that it stands in, not only what is in it. That is how an accordion holds the title that people have tapped, without asking anything of the app.
- In a row of a list, a `ScrollViewReader` scrolls nothing, and of several `scrollTo` in one turn only the last counts. `Place` therefore asks the scroll views of UIKit around a view.
- Beside the sidebar of an iPad, or the camera of a phone that lies on its side, SwiftUI tells the scroll view of UIKit how wide the content is, but not that it begins further inside. `scrollRectToVisible(_:animated:)` then ignores what stands beyond this width, such as a button at the right edge or the end of a line. `scrollVertically(to:isAnimated:)` therefore tells UIKit only how high something stands.
- On iOS 27, the `.task` of a view may start before UIKit has the view on the page. `Place.isOnPage()` waits for it. `layoutIfNeeded()` on the window is no help: it changes nothing there, and in one test the app stopped answering after it.
- On iOS 18, a lazy stack takes the first movement of its page back while it creates more of its parts, but only in a running app, not in a unit test. `NoticeArrival` therefore moves the page several times.
- A row of a list that nobody sees does not exist: its `.task` does not start, and VoiceOver hears nothing of it. A notice about a setting therefore stands in the row of its control.
- In a long `List`, the rows of a `ForEach` forget their `@State` when people scroll far away, and in a `LazyVStack` so does everything that stands in a condition. VoiceOver therefore reads a notice there once more when they come back.
- SwiftUI keeps only the line in which people begin to write above the keyboard, and it moves the page a moment after the keyboard has opened. `AboveKeyboard` therefore looks twice. The system posts `keyboardDidShowNotification` also when people move on to another field, and whenever the keyboard gets higher.
- The page does not follow a `TextField` that grows while people write: new lines disappear behind the keyboard. `AboveKeyboard` therefore looks again after every change of the text, and `WrittenText` asks UIKit for the line with the caret.
- Behind a question (`alert`), the keyboard closes. It comes back only a moment after the answer, and covers a notice that already stands there. `NoticeArrival` therefore looks again as soon as the keyboard has opened. On iOS 18, the field closes, too, and the system leads people back into it. `FieldWalk` does not take that for a step of theirs.
- SwiftUI may make a `TextField` with several lines a fraction of a point lower than its text. UIKit then takes the text for something to scroll, and the first finger on it does not move the page. In a field whose size is whole points, this happens only now and then, on iOS 27. `scrollDisabled(_:)` does not prevent it. `PageScrolling` therefore takes this gesture from the text view.
- `lineLimit(5...)` makes a `TextField` as high as five lines without the room between them. With the distance of the design system, only four of them fit. `RoomForRows` adds what is missing.
- From iOS 26 on, the bar above the keyboard floats over the page, and the system counts only a part of its height. `WrittenText` asks the `inputAccessoryView` where it stands, and `RoomAboveKeyboard` counts all of it. A `contentInset` is no help: SwiftUI resets it. Nobody can tap what shows through beside the button of the bar. Whenever the bar appears, SwiftUI warns of an "Invalid frame dimension". That comes from the bar itself, not from a size of ours.
- The bars of the system let words grow only by less than a quarter, however large the text is. A font that comes from outside, such as the one of a section, they do not limit at all: with the largest text, the words were wider than an iPhone. `KeyboardCloser` therefore sets the text style in the bar and hands over the text size itself, up to the largest one with which the words fit.
- If a page scrolls to a field that takes the focus at the same time, iOS 18 may only bring the field above the keyboard, instead of its question to the top. People see both either way.
- On iOS 18, an empty `TextField` adds its `lineSpacing` to its height, and gets lower with the first letter. A field for a single line sets it to zero. On iOS 27, an empty field is up to two points lower with large text.
- `@State` is a macro since Xcode 27: give it its value where you declare it, never through `_name = State(…)`.
- SwiftUI makes a link out of every address that stands in a `LocalizedStringKey`, such as the one of an example in a hint. It takes the color of links, so that it is blue on blue in a filled button, and a tap on it leads out of the app instead of reaching the control. `withoutLinks(in:)` therefore gives every label, title and hint its color, and `AddressTests` compares them. Values that are put into a key, as in `"\(name)"`, stay as they are.
- `.help(_:)` sets the hint of VoiceOver on iOS. A hint of the component follows after it.
- An `alignmentGuide` is ignored if its view stands in a condition inside an `overlay`. Let the view stay there and become transparent.
- `.animation(_:value:)` also moves a control that gets another place at the same time. `.fadingColors(with:)` lets only its colors move.
- `.geometryGroup()` rounds the size of what is in it to pixels. Dots then take the place of the last letters of a word that lacks the smallest fraction of a point. `WholePoints`, which is part of `.fadingColors(with:)`, prevents this.
- A stack with a limited height, as on a page that does not scroll, shares it evenly among its parts and cuts texts off although there is room for all. A component ends with `.takingNeededHeight()`, which prevents this.
- A control that fills its line tells a `Layout` the whole width of the line. The width that its words need is the answer to `.unspecified`.
- SwiftUI sets hyphens only in a text whose first character has a text style of the system, and by the rules of the language that the device has. In Inter, long words break between any two letters. `HeadingWords` therefore begins with an invisible character in such a style and names the language of the app, with the method of `Text`, not with that of `View`. A zero-width space would leave the first line empty, a word joiner does not.
- A hyphen may stick out of its line, where SwiftUI cuts it off, also in the typeface of the system. And a text with hyphens claims less room than it needs when SwiftUI sets it again to draw it, so that on iOS 18 its last line gets lost. `HyphenRoom` claims the whole room and makes the letters of such a line narrower. `displayPadding` and `allowsTightening(_:)` help with neither.
- A text that SwiftUI may hyphenate no longer avoids a single word in its last line, whatever its text style is. `HeadingWords` therefore shows it only if the system has set a hyphen, which `Text.LayoutKey` tells, and otherwise the same words as any other text.
- Whether a shape mirrors by itself depends on the app around the library; tests on iOS 18 do not mirror it. A shape that points somewhere says it with `layoutDirectionBehavior`.
- An asset catalog mirrors a symbol for the other reading direction, but whatever UIKit draws from it stays as it is, and `Image(uiImage:)` ignores `imageFlippedForRightToLeftLayoutDirection()`. `UIImage(dbf:in:)` therefore asks for the symbol in the direction that people read.
- The contrast and the text size that SwiftUI hands down from view to view do not reach sheets, menus and dialogs. They follow the window: whatever an app offers in its own settings goes there as a `WindowSetting`. Values of our own (`@Entry`) do reach a sheet or a popover, also where they should not: white words from a dark band stood there on white ground. What belongs only to its page, such as its surface or its toolbar, is a `PageBoundKey`. UIKit passes it on and begins anew with everything that opens.
- Font, colors, tint and the distance of lines always reach a sheet or a popover, even the words in its bar. iOS limits the growth only of its own font there: in ours, a button of the bar grew until iOS hid it behind „…“. `.dbfPresentation()` starts all of it anew.
- On iOS 18, the accent color overlooks the contrast that an app hands to its window, both in sheets and in an app that starts with more contrast. `dbfMoreContrast(_:)` therefore gives the window the stronger color of links itself.
- From iOS 26 on, the buttons in the bars are black, or white in dark mode. A `.tint(_:)` around them turns them blue. That is why `DbfNavigation` takes its own back for the pages.
- A `NavigationStack` inside another navigation, as in the catalog of the showcase, shows no bar of its own. The `Exhibition` shows it.
- Before iOS 26, the tab bar shows the areas that are not the current one in a gray that is too pale, and SwiftUI cannot change it. `TabBarColors` does so with UIKit, before the area appears: any later, a navigation that appears in a running app keeps its gray. In a phone that lies on its side, the bar fits every symbol into a square of 20 points.
- The number at an area is white on red, 3.6 : 1. An iPhone takes other colors from the `UITabBarItem`, on iOS 26 only if the state `.selected` has them, too. The bar at the upper edge of an iPad takes none, and no `UITabBar` stands in its window. `CountPlace` therefore puts the number behind the name there.
- If a view appears behind a control or vanishes there while a finger rests on it, SwiftUI gives the control a new accessibility element, and whoever holds the old one loses it. The mark of `ActionStart` therefore always stands there.
- A `NavigationLink` without a `NavigationStack` around it is disabled, without a word in the console. Its label learns it from `isEnabled`, and so does the warning `noNavigation`.
- On iOS 18, the field of `searchable` hides until people pull the list down. `SelectionPage` asks for a place in the drawer of the bar with `displayMode: .always` there.
- The sentence of a tip is gray in light mode, 2.9 to 3.4 : 1, and so is its cross on iOS 18. `DbfTipViewStyle` therefore draws everything but the surface and its arrow.
- The sentence below the title of an `alert` (`message`) is gray from iOS 26 on, and on iOS 27 only 3.3 : 1. No style of its `Text` changes that. The whole question therefore stands in the title.
- The prompt of `searchable` is gray, with only 2.9 : 1 on an iPad with iOS 27 and 3.2 : 1 on iOS 18, and no style of its `Text` changes that. `SearchPromptPainter` therefore gives an `attributedPlaceholder` to the field of UIKit. From iOS 26 on, the field gets its prompt anew while the page appears, on an iPhone sometimes only a moment later. The painter therefore goes on for a second.
- `.background(_:in:)` does not mirror its shape from right to left. A shape that points somewhere is a view of its own: `.background { shape.fill(…) }`.
- Beside the camera of a phone that lies on its side, a color in a `background` goes on up to the edge of the window, but a view in it ends with the page. `BandArc` therefore ignores the safe area there, and `BandExtent` counts it.
- VoiceOver reads the parts of one container in the order of their places, line by line. With two cards side by side, it read both titles before both texts. `.accessibilityElement(children: .contain)` keeps together what belongs together. A button beside words begins higher than their first line, because its target is larger, and so it may come before them. `.accessibilitySortPriority(_:)` on the words sets the order within their container, as in `TipContent`.
- A `ForEach` gives its rows the identity of their elements. If a field has the same one, the page scrolls to whichever comes first.
- A binding that a `ForEach` makes for a row, as in `ForEach($questions)`, finds its element by its number. If somebody keeps it and calls it after the element has gone, the app crashes. The sections of an accordion therefore close themselves as soon as another one opens, and `OpenSection` keeps none of their bindings.
- When the items of a list get another width, such as when somebody turns the device, or when one before them vanishes, `scrollPosition(id:)` keeps only how far the list has moved. It stops at some other item, and iOS 27 may forget which one stood in front. `ItemInFront` therefore keeps the item and lets the list look for it once more.
- `ViewThatFits` and a condition create their parts anew when another arrangement fits, such as when somebody turns the device. Whatever had the focus loses it. An `AnyLayout` keeps its parts, as in `CarouselParts`.
- If a view appears in the same moment in which a value changes, its `onChange(of:)` never hears of that. An answer that came with the end of the first second therefore left the room of a loading sign on the page. What has to happen in any case does not depend on it, as in `LoadingCourse`.
- A `.task(id:)` starts anew whenever its view comes back, such as from another page, although its `id` is the same. What VoiceOver should say only once is therefore taken back as soon as it was said, as in `announcesOnce(_:)`.
- The same widths may make different sums if they are added in another order. A row that gets exactly the width that it has asked for then seems too narrow by the smallest fraction of a point, and breaks. `fits(in:)` overlooks this fraction.
- No gesture tells that people scroll with the status bar, with a key, or with a command of VoiceOver or Voice Control. `GlideListener` therefore watches `contentOffset` while `isScrollAnimating` is true. The library itself moves a page to an answer at once, or it would take its own movement for one of theirs. As soon as the keyboard has opened, the system glides to the line in which people write, if they do not see it. `Glide` therefore leaves out what follows within a second, and the listener looks a moment later, because the system may have heard of the keyboard first.
- An area that an app adds later has a new `UITabBarItem` without any colors. `TabBarPainter` therefore paints all items anew whenever something about the areas changes.
- A popover with a `NavigationStack` claims only the height of texts that take no more than one line, because the system asks for it without a width. `dbfPresentation()` therefore measures what the popover scrolls.
- On an iPad, a popover opens above its button wherever it fits there, and covers what stands above. With `arrowEdge`, it stays on one side and shrinks to a strip where there is no room. But iOS keeps free what a popover belongs to. `.popover` therefore stands at the content and its button together, as in `CaptionSettings`.
- In the bar of a sheet, a title between two buttons has no room on an iPhone, and iOS cuts it off. It stands in the content instead, as in `LinkTask`.
- With the keyboard control of iOS (Full Keyboard Access), an arrow key moves the focus straight ahead to whatever stands outside of the element that has it. None of them leads to what this element covers. In a carousel, the dots or the number therefore take the focus, never the list with its cards and arrows, and the row of dots is as long as its line (`hearsCarouselKeys(_:)`). Of all keys, only Home and End get to `onKeyPress` then.
- Without this control, an iPad moves the focus only to fields and to views that are `focusable`, never to buttons or links, and an iPhone moves none at all.
- `isFocused` in the environment of a style knows nothing of the keyboard control, and a `Link` with `.focused(_:)` gets out of its reach. A card therefore shows only what the system draws around it and on it.
- `.accessibilityElement()` makes an element that counts as something to press. Voice Control, Switch Control and the keyboard control then stop at it, although nothing happens there. What only tells something says so with `.accessibilityRespondsToUserInteraction(false)`, such as the dots of a carousel.
- Before iOS 27, the keyboard control skips a text with a link. `.accessibilityRespondsToUserInteraction()` lets the whole text take the focus, as in `LinkOfWholeText`.
- iOS presses a text with a link in the middle of this link, for VoiceOver and Voice Control as well as for the keyboard control. If the link goes on in the next line, this point may lie beside both of its parts, and nothing opens. `LinkOfWholeText` therefore gives the text an action of its own.
- For a `TextField` with several lines, SwiftUI keeps the Return key of a connected keyboard for itself. While the key is down, the text refuses whatever people write, even the word that they have just put together in Japanese. When it goes up, SwiftUI closes the text and sends the form of the app (`onSubmit`), whatever `onKeyPress` answers. If the text opens again at once, letters still get lost when people write fast. `useTextAreaKeys()` therefore gives this one text a class at run time, as key-value observing does, in which the key belongs to UIKit again.
- Tab writes a tab into such a text, on an iPad also together with Shift, so that nobody gets out of the field again. The same class therefore offers a `UIKeyCommand` for it (`tabKeyCommands`), which comes before the text. With the keyboard control, `onKeyPress` would sometimes hear nothing before iOS 27.
- When an app disables a `TextField` with several lines, the text itself stays as it is, and only the view around it lets no finger in any more. The tab key of an iPhone still leads there, people can write, and as soon as the app enables the text again, it opens by itself. `ClosedText` therefore sets `isEditable`, and it does so in `onChange(of:)`: an app may lead people into the text as soon as it is enabled, and a `.task(id:)` comes too late for that. If an app enables a field and sets the focus in one step, SwiftUI mostly overlooks the focus, also with a field for a single line. If the text answers `canBecomeFirstResponder` with no instead, the tab key never gets out of the field before. `FieldsOnPage` leaves out everything in a view whose `isUserInteractionEnabled` is false, because an app may have such texts of its own.
- VoiceOver never says that such a text is unavailable, as it does for a field with a single line. What an app sets as `accessibilityTraits` of a text view does not reach it, and on iOS 27 a text that is not editable even loses its name and its hint. A field with a single line therefore speaks for the text area, as in `SpokenAvailability`.
- From iOS 26 on, a text stays open behind a question, and a command of its page would lead people into a field there. UIKit asks a text for its `keyCommands` anew at each key, so that it can leave the key to the buttons of the question. Behind a popover on an iPad, people go on writing in the text, and so the key leads on there. An iPhone shows a popover as a sheet, although its `modalPresentationStyle` stays `.popover`: only the `activePresentationController` tells which of both people see.
- `markedTextRange` tells not only the character that people put together, as in Japanese. In English, the system also marks how it proposes to end a sentence. Only behind a character of people stands the caret (`isComposing`).
- If the style of a toggle is made of a button with words, VoiceOver offers a second action with these words, which does the same. The style therefore hides them, and the toggle itself has the name.
- A `DisclosureGroup` in an `accessibilityRepresentation` is a mere text: before iOS 27 it has no state, and the keyboard control never gets to it. The title is therefore a button of its own, the `DisclosureButton`. From iOS 27 on, SwiftUI tells the state of such a button by itself. Before, only words can do so, in its value.
- The system also moves the focus by itself: into a question that opens, back to the page, and away from a control that vanishes. Nobody has gone on to something else then. A step that a keyboard makes has a `focusHeading`, one of the system has none (`KeyboardStep`). VoiceOver tells no difference, so `FocusWalk` leaves out what follows within a second.
- The first result of `lazy.compactMap { … }` on an array is worked out twice. In a search that calls itself for the parts of each view, the time therefore doubles with every level, and the app stood still for seconds. Such a search is a loop that ends with the first result, as in `textViewInFront`.

## Accessibility

- **WCAG 2.2 level AA is the minimum** for every component in every state. Level AAA SHOULD be met wherever feasible: 7 : 1 for running text, targets of 44 × 44 points.
- VoiceOver learns name, value, state, role and hint of every control, in the order in which people see them. What only decorates is hidden from it. Voice Control finds a control by its visible words.
- Texts grow to the largest accessibility sizes. Nothing is cut off, nothing overlaps, and rows become columns before words break.
- Color is never the only sign. A state shows in a second way too, such as a symbol, a frame or a weight.
- Contents stand on solid surfaces, never on Liquid Glass; only the bars and menus of the system keep it.
- Whatever is not available says why.
- The focus only moves where people expect it, such as to the error summary after they have sent a form. Nothing closes by itself, nothing flashes, and movement stops where people have asked for less of it.
- Automated tests find only part of all barriers. After a visible change, look at the showcase in a simulator: small iPhone and iPad, light and dark, with more contrast, very large text, from right to left. Tell the requester which checks with VoiceOver, Voice Control and a keyboard are still open on a device.

## Test-driven development

Everything MUST be tested, and the tests come first:

1. Write a test that describes the intended behavior, run it and see it fail for the expected reason.
2. Write the simplest implementation that makes it pass.
3. Refactor while all tests stay green.

- `Tests/` mirrors the folders of `Sources/`. Test rules as values, in all branches. What only a rendered view shows, such as the size of a target or whether its words are whole, stands in `Tests/DbfUITests/Rendering`.
- The library remembers the last action for the whole app (`LastAction.shared`). Suites that use it therefore stand in an extension of `LastActionInPages`, where one test runs after the other.
- Unit tests run without an app, and so without a scene of windows: a sheet or a popover does not open in them, or does not get rid of what its page hands down. Whatever opens above a page is tested in the running showcase, as in `PopoverTests`. No page glides there either: `setContentOffset(_:animated:)` leaves it where it is. `GlideListenerTests` therefore moves a page of its own. And `UIAccessibility.convertToScreenCoordinates(_:in:)` forgets there where a view stands in its window, so that all of them seem to stand at the same place. `UIView.frameOnScreen` therefore hands it the place in the window.
- A test keeps a window or a view in a variable, as with `OpenPage`, and never in a property of its suite. If the test waits for nothing, Swift Testing releases the properties on another thread, and UIKit crashes, often in the middle of the next test.
- The compilers have faults that end them without a message about the code. Swift 6.2 (Xcode 26.3) fails on a binding to an optional value that is made by hand, such as `Binding<String?> { … } set: { … }`: a test uses an `@Observable` model and `Bindable`, the library a value with a property for it, as `ItemInFront.position`. Swift 6.4 fails on `try #require(action)()`: give the action a name first.
- `Showcase/UITests` holds what only a running app shows: a tap on a question leads into its field, an error to the place where it is corrected. `AccessibilityAuditTests` runs Apple's audit on every part of every example in light and in dark mode, without its two checks of the text size, which raise false alarms. It overlooks the bars, the dialogs and the search field of the system, whose words `contrast(without:)` measures in a picture. What it reports although it is no barrier, such as the words behind a popover or the empty proposals of the keyboard, `Exhibit.isFalseAlarm(_:)` sorts out.
- On iOS 27, this audit never comes to an end with some pictures: its check of contrasts counts the colors on and on, always when the page stands at the same place. It gives up after 15 seconds, but goes on counting until the simulator shuts down. Each try at the same place takes another core of the machine, and after two of them no test can start any more. `AccessibilityAuditTests` therefore moves the page a little before the second try.
- What opens from an example, such as a page, a sheet or a popover, has a line in `Opening.all`. The audit and the pictures then open it, look at it and close it again. On an iPad, what lies behind it stays visible to the tests, on an iPhone only sometimes. Nothing may scroll there, because a popover closes as soon as its page moves: `Exhibit.isOpened` tells it.
- On iOS 18, the tests find no place for a transparent text any more as soon as SwiftUI gives its view other values. The line that tells them where an example ends is such a text, because it must not show through behind a dialog. In the `Exhibition`, every example therefore begins anew (`id(_:)`), also if it has the same parts as the one before it.
- The tests also see what VoiceOver never gets, such as the symbol of a button, and on iOS 18 even the mark of an `ActionStart`. Both have the name of their control. `namesInOrder()` therefore counts a name that several parts share only once.
- A test cannot turn on the dark mode of the device: `xcodebuild` ignores `XCUIDevice.appearance` without a word. The `Exhibition` takes its mode from `Start`.
- On a fresh simulator, the system covers the keyboard with an introduction, on iOS 18 together with the bar above it, and what a test types gets lost. `launched(at:with:)` tells the system that people know it already.
- On a new machine, the first start of a simulator takes several minutes, and that of an app or the keyboard may take some, too, because the system reads all its parts from the disk. Xcode waits only a moment for them, and starts the simulator only with the tests. The workflows therefore run `Scripts/prepare-simulator.sh` before, which waits until the simulator is ready and starts the showcase once. What goes wrong then does not count.
- If a finger rests on a text field for a moment before it moves, iOS does not scroll the page, also with fields of its own. `scrollOn(by:)` therefore moves it at once.
- A busy machine takes seconds for a single look at the app. UI tests wait with `timeout: .patience`, and `Scripts/test.sh` gives a failed test a second try.
- `isHittable` is true as soon as people see a part of an element, on iOS 18 also behind the keyboard. On iOS 27, a test may stop when it asks an element far away from the screen. `comesIntoView()` waits until people see all of it, `staysOutOfView()` watches only its frame.
- When the time of a `wait(for:toEqual:timeout:)` is over, XCTest breaks off the look that it is just taking. The element then seems to be gone, and `isHittable` may even stop the test. Whoever watches that nothing changes meets this every time. `staysInView()` and `staysOutOfView()` therefore look in a loop of their own, which takes every look to its end.
- In a UI test, `typeKey` presses the Tab key while people write, but the app never hears of the Return key, and no key moves the focus of the keyboard control. A unit test tells a text that a key goes down and up with a `ToldPress`. SwiftUI makes no accessibility elements in a unit test without an app. What a keyboard reaches is therefore tried on a Mac: `osascript` tells „System Events“ to press keys in the simulator, and `UIFocusSystem` tells the app where the focus is. Xcode 27 shows its simulators in the Device Hub, where the first Tab key only leads from the Mac into the device.
- `keyboards` is only as large as the keys. The words that the system proposes stand above them, and so does the button that closes the keyboard of a text area. `room` in `XCUIElement+View` counts them all. The frame of a text area ends at the keyboard, even if the text goes on behind it; the count below it tells whether people see its end.
- The showcase only seems to send something. `Connection.slow(seconds:)` lets a test do something while people wait for the answer.
- A UI test that has run for 15 minutes cannot start the app again: the system says "Failed to terminate". Starting it also takes the longest. Whoever visits all examples therefore starts the `Exhibition` once.
- Contrasts are tested in light and dark mode, each with and without more contrast: texts and lines on every surface in `ColorTests`, controls in each of their states and on each surface on which they may stand in `PaletteTests`, those of a carousel in `CarouselColorTests`. A new pair of colors gets its place there. `Appearance+LeastContrast` holds what the design system demands.
- Test code follows the same rules as all other code.

## Architecture and code

### Structure

- Every module, type, method and function MUST have **exactly one responsibility** at its level of abstraction. If describing it needs an "and", split it.
- Everything MUST be small and simple: as little as possible, as much as needed. Do not write code for needs that nobody has yet.
- Folders follow the domains of the design system, not technical kinds: no folders such as `Utils`, `Helpers` or `Extensions`.
- Use the patterns of SwiftUI: composition of views, styles, view modifiers, preference and container values, the environment. Views hold no business logic.
- Prefer values to classes. Everything is as private as it can be.

### Names and comments

- Names MUST say clearly, in the words of the domain, what something is and what it is for, so that the code reads nearly like natural language: `parts.map(\.containerValues.formPart)`, `.warnsDevelopers(about: misuses)`. Avoid unclear abbreviations and generic names such as `data`, `info` or `manager`.
- **Inline comments are not allowed**, neither in Swift nor in scripts or configuration files. Say it with a name.
- **Every type, extension, function, method, initializer, property, constant and case MUST have a doc comment** (`///`), whether public or private, also in tests and in the showcase.
- Doc comments describe purpose and contract: what something is, what it is for, why it is needed where that may surprise, and its parameters, return value and errors (`- Parameters`, `- Returns`, `- Throws`). They do not describe how it works. The first paragraph is one sentence.
- Public types show how to use them in a short sample.
- Scripts and workflows start with a comment that says what they are for.

SwiftLint and swift format check these rules as far as they can. Never switch off a rule without asking.

### Formatting

`swift format` (`.swift-format`: four spaces, 110 characters per line) and `.editorconfig` define the format. `Scripts/lint.sh --fix` applies it.

## Pictures for the manual

- Every `Example` in the showcase has a name in kebab case that says what it shows, such as `button-loading`. The manual's pictures have the same name with the mode behind it: `button-loading_light.png` and `button-loading_dark.png`.
- `Scripts/take-screenshots.sh` takes all of them on an iPhone and on an iPad, with two pixels per point. `Screenshots/` is not committed.
- It takes two more of each example, which are not for the manual: `_large-text` and `_right-to-left` show whether a component stands the largest text and the other direction. Look at them after every visible change. An example that is higher than the screen continues in `button-variants-2_large-text.png`.
- The manual gets only the pictures that explain something, as the rules of the design system ask for images: an alternative text, a caption, both modes, and small files.
- Look at each picture in both modes, shrink it with `optipng -o2` and copy it to `../design-system/docs/public/ios/`. The name of a picture from the iPad ends with `-ipad` before the mode: `navigation-areas-ipad_light.png`.
- Pictures show the library as it is. Never edit or invent them.

## Publication

The library is under the [MIT license](LICENSE). The ring of the logo, Inter and Tabler Icons are exceptions, named in `README.md`.

Its address is https://github.com/digitale-barrierefreiheit/incl-ios. A version is a tag such as `0.1.0` on `main`, which apps get through Swift Package Manager. Versions follow [Semantic Versioning](https://semver.org): to remove or rename something public, to change its meaning or to require a newer iOS is a breaking change. Identifiers of apps and subsystems begin with `org.digitale-barrierefreiheit.ui`.

Agents MUST NOT publish anything – a repository, a version, a release – without being asked.

## Definition of done

A task is done when:

- [ ] the component does what its page in the manual says, and the requester knows every open question,
- [ ] the page describes the interface and shows it where a picture helps,
- [ ] the tests were written first, and all of them pass, also in a simulator with the oldest and the newest system,
- [ ] `Scripts/lint.sh` reports no problems,
- [ ] visible changes were checked as described under Accessibility, or the requester was told which checks are still open,
- [ ] the showcase shows the change,
- [ ] every declaration has a doc comment, and there are no inline comments,
- [ ] `README.md` and this file are up to date.

## Git

- Commit, push and open pull requests only when asked.
- Commit messages are one English sentence in the past tense ending with a period, e.g. `Added the error summary.`
- As in the association's other repositories, code, commits, issues and pull requests MUST NOT carry any note about AI tools that took part, even if a tool adds it by default.
- Never commit pictures from the simulator, build output, secrets, personal data or details of internal systems: the repository is public, and what was pushed once cannot be taken back.

## About this file

- `AGENTS.md` is the single source of instructions for all AI agents. Files for single tools, such as `CLAUDE.md`, only refer to it.
- Keep it current: a change to conventions, commands or structure updates this file in the same commit.
