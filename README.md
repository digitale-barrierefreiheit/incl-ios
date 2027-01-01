# InCL iOS

**Inclusive Component Library for iOS** – the components and layouts of the [design system](https://design.digitale-barrierefreiheit.org/) of [Digitale Barrierefreiheit e.V.](https://digitale-barrierefreiheit.org/) for iPhone and iPad apps with SwiftUI.

Forms, links and notices that everyone can use need many details that are easily forgotten: names for VoiceOver and Voice Control, error messages that belong to their fields, targets that are large enough, texts that grow, colors that stay readable in dark mode. These components bring them along. You add one package, and write:

```swift
DbfTextField(
    "E-Mail-Adresse",
    text: $email,
    hint: "An sie schicken wir die Bestätigung.",
    error: errors[.email]
)
```

> [!NOTE]
> The library has no release yet. [Until then](#until-the-first-release), your app takes its latest state.

## Set up

You need Xcode 26 or later. Your app has to require iOS 18 or iPadOS 18, or later.

### In an Xcode project

1. Choose _File_ > _Add Package Dependencies_.
2. Enter `https://github.com/digitale-barrierefreiheit/incl-ios`.
3. Add the product `DbfUI` to your app.

### In a Swift package

```swift
let package = Package(
    name: "MyFeature",
    platforms: [.iOS(.v18)],
    dependencies: [
        .package(url: "https://github.com/digitale-barrierefreiheit/incl-ios", from: "0.1.0")
    ],
    targets: [
        .target(name: "MyFeature", dependencies: [.product(name: "DbfUI", package: "incl-ios")])
    ]
)
```

`import DbfUI` brings everything: components, layouts, colors, texts, symbols and design tokens, and the typeface Inter. `DbfDesign` is a smaller product without components and layouts, for example for a widget.

### Accent color

iOS draws some controls by itself, such as a calendar, and gives them the accent color of your app. Take the color of our links as the color set `AccentColor` in your asset catalog. Xcode shows the fields for more contrast as soon as you tick _High Contrast_.

| Contrast | Light mode | Dark mode |
| --- | --- | --- |
| Usual | `#11558E` | `#8CC4F0` |
| More | `#0D3F6B` | `#B8DFFE` |

### Until the first release

Choose the branch `main` in Xcode instead of a version, or write in your package:

```swift
.package(url: "https://github.com/digitale-barrierefreiheit/incl-ios", branch: "main")
```

## Use the components

A page with a form that says what is wrong, at its top and at the field:

```swift
import DbfUI
import SwiftUI

struct RegistrationPage: View {
    enum Field { case email }

    @State private var email = ""
    @State private var errors = DbfFormErrors<Field>()
    @State private var position = ScrollPosition(idType: Field.self)
    @FocusState private var focusedField: Field?
    @AccessibilityFocusState private var voiceOverField: Field?

    var body: some View {
        ScrollView {
            DbfSection {
                DbfHeading("Anmeldung", level: .h1)
                DbfForm {
                    DbfErrorSummary(
                        "Deine Anmeldung wurde nicht gesendet.",
                        errors: errors,
                        focus: $focusedField,
                        voiceOverFocus: $voiceOverField,
                        position: $position
                    )
                    DbfTextField(
                        "E-Mail-Adresse",
                        text: $email,
                        hint: "An sie schicken wir die Bestätigung.",
                        error: errors[.email]
                    )
                    .textContentType(.emailAddress)
                    .keyboardType(.emailAddress)
                    .focused($focusedField, equals: .email)
                    .id(Field.email)
                    DbfButton("Anmelden") { send() }
                }
            }
        }
        .scrollPosition($position)
        .dbfSurface(.page)
    }

    private func send() {
        errors = DbfFormErrors(email.isEmpty ? [(.email, "Gib deine E-Mail-Adresse ein.")] : [])
    }
}
```

If someone sends the form without an address, the page scrolls to the error summary and VoiceOver reads it out. A tap on the error leads to the field, which shows the same message.

The [manual](https://design.digitale-barrierefreiheit.org/komponenten/) (in German) shows when to use which component, how it looks and behaves, and its whole interface for SwiftUI. Xcode shows the documentation, too, while you type.

| Component | Use it for | Manual |
| --- | --- | --- |
| `DbfButton` | an action; says when it is still going on and why it is not available | [Button](https://design.digitale-barrierefreiheit.org/komponenten/button) |
| `DbfIconButton` | closing, searching or printing, shown as a symbol | [Button](https://design.digitale-barrierefreiheit.org/komponenten/button) |
| `DbfToggleButton` | something beside a content that is on or off, such as captions | [Toggle Button](https://design.digitale-barrierefreiheit.org/komponenten/toggle-button) |
| `DbfSegmentedButton` | one of two to four short choices, such as a view | [Segmented Button](https://design.digitale-barrierefreiheit.org/komponenten/segmented-button) |
| `DbfToolbar`, `DbfToolbarGroup`, `DbfToolbarButton` | three or more buttons for the same content, such as a text; a button that can do nothing says why | [Toolbar](https://design.digitale-barrierefreiheit.org/komponenten/toolbar) |
| `DbfSwitch` | a setting that applies at once | [Switch](https://design.digitale-barrierefreiheit.org/komponenten/switch) |
| `DbfCheckbox`, `DbfCheckboxGroup` | a single consent, or several answers | [Checkbox](https://design.digitale-barrierefreiheit.org/komponenten/checkbox) |
| `DbfRadioGroup` | one answer out of a few | [Radio Button](https://design.digitale-barrierefreiheit.org/komponenten/radio-button) |
| `DbfDropdown` | one answer out of seven to about 15 | [Dropdown](https://design.digitale-barrierefreiheit.org/komponenten/dropdown) |
| `DbfSelectionList` | one or more answers out of a longer list, with a search on a page of its own | [Selection List](https://design.digitale-barrierefreiheit.org/komponenten/selection-list) |
| `DbfTextField` | an answer on one line | [Text Field](https://design.digitale-barrierefreiheit.org/komponenten/text-field) |
| `DbfTextArea` | an answer on several lines; counts the characters if there is a limit | [Text Area](https://design.digitale-barrierefreiheit.org/komponenten/text-area) |
| `DbfNotice` | what people need to know now, such as the result of an action | [Notice](https://design.digitale-barrierefreiheit.org/komponenten/notice) |
| `DbfErrorSummary`, `DbfFormErrors` | all errors of a form at its top, each leading to its field | [Error Summary](https://design.digitale-barrierefreiheit.org/komponenten/error-summary) |
| `DbfLoading`, `DbfProgress`, `DbfGoal` | something that still loads, how far an upload is, or how close a goal is | [Progress](https://design.digitale-barrierefreiheit.org/komponenten/progress) |
| `DbfBadge`, `DbfBadgeCount` | a word or a number right behind a name, such as what is full or how much is new | [Badge](https://design.digitale-barrierefreiheit.org/komponenten/badge) |
| `DbfLink`, `DbfText` | a way to a page, a file, another website or a protected area, alone or in a text | [Link](https://design.digitale-barrierefreiheit.org/komponenten/link) |
| `DbfCardList`, `DbfCard` | two to six topics, each in a few sentences | [Card](https://design.digitale-barrierefreiheit.org/komponenten/card) |
| `DbfCarousel`, `DbfCarouselItem` | three to seven pictures of the same kind, or cards, one after the other | [Carousel](https://design.digitale-barrierefreiheit.org/komponenten/carousel) |
| `DbfDisclosure`, `DbfAccordion` | more information for those who want it | [Disclosure](https://design.digitale-barrierefreiheit.org/komponenten/disclosure), [Accordion](https://design.digitale-barrierefreiheit.org/komponenten/accordion) |
| `DbfNavigation` | the three to five areas of an app, with a number where something waits | [Navigation](https://design.digitale-barrierefreiheit.org/komponenten/navigation) |

Some parts are those of iOS itself, such as [dialogs](https://design.digitale-barrierefreiheit.org/komponenten/dialog), [popovers](https://design.digitale-barrierefreiheit.org/komponenten/popover) and [tips](https://design.digitale-barrierefreiheit.org/komponenten/callout). `.dbfPresentation()` gives sheets and popovers our ground, and `.tipViewStyle(.dbf)` makes tips easy to read. The manual shows the code.

Layouts put components in order. All of them are on the page [iOS-Apps](https://design.digitale-barrierefreiheit.org/digital/ios) of the manual.

| Layout | Use it for |
| --- | --- |
| `DbfSection`, `DbfBand` | a part of a page, on the background of the page or on a surface of its own |
| `DbfSplit` | an introduction beside the main content, or above it on narrow screens |
| `DbfForm`, `DbfFormSection` | the fields of a form, and those that belong together below a heading |
| `DbfActions` | buttons side by side, or below each other where they do not fit |
| `DbfHeading`, `DbfKicker` | a heading that VoiceOver knows, and the topic above it |
| `.dbfReadingWidth()` | texts of your own, in lines that are not too long |

The online manual may not have the newest pages yet. They are in `docs/` of the [design system](https://github.com/digitale-barrierefreiheit/design-system).

## Good to know

- **Pages** are a `ScrollView` with `.dbfSurface(.page)`. Never give a component a fixed height, because its texts grow with the text size of the device.
- **Your own views** take the colors, texts and symbols of the design system: `.foregroundStyle(.dbf(.textMuted))`, `.dbfTextStyle(.body)`, `DbfSymbol(.captions)`. Colors adapt to light and dark mode and to the surface on which they stand, and get stronger for people who have asked for more contrast.
- **Settings of your app** can offer more contrast and larger text. Set `.dbfMoreContrast(settings.hasMoreContrast)` and `.dbfLargerText(by: settings.textSteps)` on its root view. Both only add to what people have set on their device, and sheets and menus follow, too.
- **Modifiers of SwiftUI** work as usual. `.keyboardType(_:)` and `.focused(_:equals:)` reach the text field, and `.disabled(true)` makes a component unavailable.
- **Your app checks the answers** and passes on what is wrong. The components show it and tell VoiceOver.
- **The page scrolls by itself** where people expect it: to the error summary after they have sent a form, to a notice that answers an action, and to the field in which they write, so that the keyboard does not cover it.
- **A connected keyboard** reaches every control as soon as people have turned on Full Keyboard Access in the settings of their device. In a text area, the return key starts a new line and never sends the form, and the tab key leads to the next field.
- **Mistakes** show early: the compiler finds a field without a label. While you debug, the console warns, for example, about a field that is not available and does not say why. These warnings have the subsystem `org.digitale-barrierefreiheit.ui`.
- **Words** that components bring themselves, such as „(freiwillig)“ or „Fehler:“, are German. Make German a language of your app, so that the words of the system beside them are German, too.
- **Nothing leaves the device:** the library sends, loads and stores nothing. It depends on no other package.

## Work on the library

### Try it

Open `Showcase/Showcase.xcodeproj` in Xcode and run it in a simulator. The app shows every component and every layout with examples. Its menu „Darstellung“ turns on dark mode, more contrast, very large text and the direction from right to left.

### Change it

You need a Mac with Xcode 26 or later, and the [design system](https://github.com/digitale-barrierefreiheit/design-system) in the folder `design-system` beside this one.

| You want to … | Command |
| --- | --- |
| run all tests in a simulator | `Scripts/test.sh` |
| run them on another device and system | `Scripts/test.sh "iPhone 16" 18.6` |
| check the style and the format of the code, or correct the format | `Scripts/lint.sh`, `Scripts/lint.sh --fix` |
| compare the library with the manual, and test the tools | `swift test --package-path Tools` |
| bring in changed colors, sizes or symbols | `Scripts/import-design-system.sh` |
| take pictures of all examples: in light and dark mode for the manual, with very large text and from right to left for you | `Scripts/take-screenshots.sh` |

Without a Mac, start the workflows „Tests“ and „Screenshots“ on GitHub. The first also runs on every push and every pull request. The second keeps the pictures as a download.

The manual comes first: it specifies every component, and a test compares both. If something is missing or wrong there, it is corrected there before the component changes. [AGENTS.md](AGENTS.md) explains how the library is built and which rules hold for its code – for people as well as for AI agents.

## License

[MIT](LICENSE), with these exceptions:

- **The ring from the logo** (`ring-outer.svg`), which shows in the emphasized band, in a button whose action goes on, in the loading sign and in the ring of a goal. The association keeps all rights to it. Outside the association's own work, ask before you pass it on: verein@digitale-barrierefreiheit.org. If you collect money with such a goal, say whose collection it is, or it looks like one of the association.
- **Inter**, the typeface, under the [SIL Open Font License](Sources/DbfDesign/Resources/FontLicense/Inter.txt).
- **Tabler Icons**, from which many symbols come, under [their own MIT license](Sources/DbfDesign/Resources/SymbolsLicense/tabler-icons.txt).
