import SwiftUI

/// What a color is for, such as text or the frame of a control.
///
/// A role is a style like a color, for example in `foregroundStyle(_:)`. It takes the right color for
/// light and dark mode, for more contrast and for the surface on which it is drawn.
public enum DbfColorRole: CaseIterable, Sendable {
    /// Token `color.role.accent`.
    case accent

    /// Token `color.role.action`.
    case action

    /// Token `color.role.action-hover`.
    case actionHover

    /// Token `color.role.background`.
    case background

    /// Token `color.role.border`.
    case border

    /// Token `color.role.border-control`.
    case borderControl

    /// Frame of a control that is not available, and the segments of a ring that are not filled yet: the gray
    /// of `border`. A role of its own, because with more contrast separators take the gray that the frames of
    /// controls have otherwise, and a control that is not available would look available.
    ///
    /// Token `color.role.border-disabled`.
    case borderDisabled

    /// Links on the calm surface (navy in light mode: 7:1 on pale blue).
    ///
    /// Token `color.role.calm-link`.
    case calmLink

    /// Links on the calm surface and in notices under a pointer: one step darker than calm-link in light
    /// mode, as link-hover is than link; white in dark mode.
    ///
    /// Token `color.role.calm-link-hover`.
    case calmLinkHover

    /// Visited links on the calm surface and in notices: the washed-out twin of `calm-link` (9.6:1 on Blau
    /// 75); in dark mode the one of Blau 300.
    ///
    /// Token `color.role.calm-link-visited`.
    case calmLinkVisited

    /// Attributes, properties and parameters in code samples, one color in every language, so that the
    /// samples of a component can be compared across platforms.
    ///
    /// Token `color.role.code-attribute`.
    case codeAttribute

    /// Keywords in code samples: words of the language and its fixed values, such as `val`, `@apply`, `true`
    /// and `nil`.
    ///
    /// Token `color.role.code-keyword`.
    case codeKeyword

    /// Names that a language or platform brings, in code samples: elements, types and functions.
    ///
    /// Token `color.role.code-name`.
    case codeName

    /// Names of the design system in code samples – classes, components and tokens –, in the blue of the logo
    /// and in semibold, so that they stand out from what a language or platform brings.
    ///
    /// Token `color.role.code-own-name`.
    case codeOwnName

    /// Texts and numbers in code samples.
    ///
    /// Token `color.role.code-value`.
    case codeValue

    /// Token `color.role.emphasis-action`.
    case emphasisAction

    /// Token `color.role.emphasis-action-hover`.
    case emphasisActionHover

    /// Lines on the emphasis surface, which `roles-emphasis` hands to its content as `border`: a washed-out
    /// blue, as strong as white at about a third of its opacity (2.9 : 1, in dark mode 2.8 : 1), but opaque,
    /// so that lines that cross show no dots and apps can use it too. Also the frame of a control that is not
    /// available there.
    ///
    /// Token `color.role.emphasis-border`.
    case emphasisBorder

    /// Focus of a link in running text on the emphasis surface, as `focus-in-text` elsewhere: yellow in both
    /// modes, since the surface is dark in both.
    ///
    /// Token `color.role.emphasis-focus-in-text`.
    case emphasisFocusInText

    /// Token `color.role.emphasis-link`.
    case emphasisLink

    /// Marker stripe behind white text on the emphasis surface.
    ///
    /// Token `color.role.emphasis-marker`.
    case emphasisMarker

    /// Token `color.role.emphasis-on-action`.
    case emphasisOnAction

    /// Focus of a link in running text on the emphasis surface, as `on-focus-in-text` elsewhere (14.2 : 1 on
    /// `emphasis-focus-in-text`; white text on it 17.6 : 1).
    ///
    /// Token `color.role.emphasis-on-focus-in-text`.
    case emphasisOnFocusInText

    /// Ornaments and numerals on the emphasis surface.
    ///
    /// Token `color.role.emphasis-ornament`.
    case emphasisOrnament

    /// Ring motif shining through the emphasis surface (decorative, deliberately low contrast).
    ///
    /// Token `color.role.emphasis-ring`.
    case emphasisRing

    /// Crisp shadow of an emphasis card that stands apart, which `roles-emphasis` hands to the card as its
    /// `shadow`: in light mode the gray of every other card's shadow, in dark mode Blue 800, a step lighter
    /// than the card's Blue 900. There the offset reads as a lighter edge of the navy layer in its own hue,
    /// not as a shadow cast by the light of „Ebenen“; a gray edge behind navy looked like a plate out of
    /// register. In dark mode it differs from the page by 1.6 : 1, as the shadow of other cards does, and
    /// from the card by 1.3 : 1; in light mode it is the shadow of other cards. Paper shows no shadow.
    ///
    /// Token `color.role.emphasis-shadow`.
    case emphasisShadow

    /// Token `color.role.emphasis-text`.
    case emphasisText

    /// Words of a button that is not available on the emphasis surface, which `roles-emphasis` hands to its
    /// content as `text-disabled`: the gray of dark mode in both modes, since the surface is dark in both
    /// (5.8 : 1, in dark mode 7.6 : 1).
    ///
    /// Token `color.role.emphasis-text-disabled`.
    case emphasisTextDisabled

    /// Token `color.role.error`.
    case error

    /// Token `color.role.error-surface`.
    case errorSurface

    /// Focus of a link in running text: in Jetpack Compose its fill, on websites the inner line of its focus
    /// ring, which stands out from the surface. Neutral 950 on light surfaces, yellow in dark mode and on the
    /// emphasis surface (`emphasis-focus-in-text`).
    ///
    /// Token `color.role.focus-in-text`.
    case focusInText

    /// Inner line of the focus ring around a control: dark in light and in dark mode. On a dark page it looks
    /// like a gap, which keeps the yellow line apart from a light blue fill (1.5 : 1 beside each other).
    ///
    /// Token `color.role.focus-inner`.
    case focusInner

    /// Outer line of the focus ring around a control: yellow in light and in dark mode. It shows the focus on
    /// dark surfaces, the inner line on light ones.
    ///
    /// Token `color.role.focus-outer`.
    case focusOuter

    /// Token `color.role.heading`.
    case heading

    /// Bar and symbol of an important notice: colours of the brand, the navy of the website on light surfaces
    /// and paper, the yellow of the logo in dark mode; its word stays in the text color.
    ///
    /// Token `color.role.important`.
    case important

    /// Surface of an important notice: as calm as the other four types, in neutral instead of a hue of its
    /// own; its content keeps the calm roles.
    ///
    /// Token `color.role.important-surface`.
    case importantSurface

    /// Token `color.role.info`.
    case info

    /// Token `color.role.info-surface`.
    case infoSurface

    /// Token `color.role.link`.
    case link

    /// Token `color.role.link-hover`.
    case linkHover

    /// Visited links in running text and in link lists: a washed-out twin of `link` at its lightness, 7.7:1
    /// on white. Navigation, calls to action, buttons and the titles of cards keep no visited state. Surfaces
    /// set it with their other link roles.
    ///
    /// Token `color.role.link-visited`.
    case linkVisited

    /// Marker stripe behind text; the text keeps its color and reaches 7:1 on it.
    ///
    /// Token `color.role.marker`.
    case marker

    /// Token `color.role.on-accent`.
    case onAccent

    /// Token `color.role.on-action`.
    case onAction

    /// Focus of a link in running text: in Jetpack Compose its text, underline and symbols on `focus-in-text`
    /// (14.2 : 1), on websites the outer line of its focus ring, on which the text after the link stays
    /// readable (10.6 : 1, in dark mode 13.7 : 1).
    ///
    /// Token `color.role.on-focus-in-text`.
    case onFocusInText

    /// Words, symbol and check mark on a toggle button or a segment that is on and on the chosen possibility
    /// in the open list of a dropdown, knob and check mark of a switch that is on, and the number in the box
    /// of a Pagination.
    ///
    /// Token `color.role.on-selected`.
    case onSelected

    /// Words, symbol and check mark on a toggle button, a segment or a checkbox that is on but not available,
    /// and knob and check mark of such a switch.
    ///
    /// Token `color.role.on-selected-disabled`.
    case onSelectedDisabled

    /// Shapes from the logo next to text – kicker stripe, quotation line, list markers – the lines around a
    /// callout, and the bars that mark what is current: the page in the navigations. Those bars carry a
    /// state, and the lines around a callout show what belongs together, so the role keeps 3 : 1 on the
    /// background and on the calm surface (non-text, tests/unit/contrast.spec.ts).
    ///
    /// Token `color.role.ornament`.
    case ornament

    /// Numerals set as ornament, e.g. step numbers (text, ≥ 7:1).
    ///
    /// Token `color.role.ornament-text`.
    case ornamentText

    /// Surface of a toggle button or a segment that is on: the blue of the buttons, inside its own frame,
    /// with nothing between them. Also the track of a switch that is on and the surface of the chosen
    /// possibility in the open list of a dropdown, and the box around the number of the current page in a
    /// variant of the Pagination. Blue is the color of „on“ throughout, as in the box of a checked checkbox
    /// and the dot of a radio button. A role of its own beside `action`, so that apps can tell a chosen
    /// option from an action. It carries white words at 7.7 : 1 and stands out from the page by as much; the
    /// frame in the color of controls and the height of 44 px tell it from the primary button. No button
    /// without a direction, rounded at both ends like it, stands beside toggle buttons: a primary one would
    /// look almost like one that is on, a secondary one like one that is off. It prints where these controls
    /// do, in forms and in the examples of the manual, because a toggle button with a symbol has no check
    /// mark, and neither has a switch unless its page chooses it.
    ///
    /// Token `color.role.selected`.
    case selected

    /// Surface of a toggle button, a segment or a checkbox that is on but not available, and of a switch, and
    /// the knob of such a switch that is off: the fill stays and loses its color. It stands out by 4.3 : 1
    /// from one that is off and not available, in dark mode by 3.7 : 1, so that people see at a glance what
    /// was chosen, also without a check mark. On paper a checkbox has no fill. With more contrast it stays as
    /// it is: a step further it would come closer to the blue of one that is available, 1.4 : 1 instead of
    /// 1.5 : 1, while now the two are 2.1 : 1 apart, in dark mode 2.7 : 1.
    ///
    /// Token `color.role.selected-disabled`.
    case selectedDisabled

    /// A toggle button that is on, under a pointer: a step darker, in dark mode a step lighter, like the
    /// primary button; so do a switch and the box in a Pagination. A chosen segment does not change, since
    /// choosing it again does nothing.
    ///
    /// Token `color.role.selected-hover`.
    case selectedHover

    /// Crisp shadow of every card that stands apart, a decoration: a step closer to the page than the
    /// separators (`border`), which frame a plain card, so that the shadow stays subtle and shy; the link of
    /// a card is known by the underline of its title, not by the shadow. Neutral 200 in light mode; Neutral
    /// 800 in dark mode, lighter than the card, where it reads as a lighter edge of the layer, because a
    /// darker shadow would vanish on Neutral 950. Paper shows no shadow.
    ///
    /// Token `color.role.shadow`.
    case shadow

    /// Token `color.role.success`.
    case success

    /// Token `color.role.success-surface`.
    case successSurface

    /// Token `color.role.surface-calm`.
    case surfaceCalm

    /// Background of code examples.
    ///
    /// Token `color.role.surface-code`.
    case surfaceCode

    /// Surface of text fields, text areas, dropdowns, empty checkboxes, radio buttons, primary buttons and of
    /// toggle buttons, segments and switches that are off, while they are not available (disabled): a pale
    /// gray, on which `text-disabled` keeps 6.5 : 1 in light mode and 7.6 : 1 in dark mode, although WCAG
    /// exempts disabled controls. The emphasis surface sets it to itself, because a pale gray would glare
    /// there. Read-only fields have no surface; they look like text.
    ///
    /// Token `color.role.surface-disabled`.
    case surfaceDisabled

    /// Token `color.role.surface-emphasis`.
    case surfaceEmphasis

    /// Surface of a plain card: the page background in light mode and on paper; Neutral 900 in dark mode, a
    /// step lighter than the page (1.24 : 1); its frame (`border`) carries the edge. Also of the open list of
    /// a dropdown, which lies above the page; its frame is `border-control`.
    ///
    /// Token `color.role.surface-raised`.
    case surfaceRaised

    /// Token `color.role.text`.
    case text

    /// Words, symbols and marks of a control that is not available: the gray of `text-muted`. A role of its
    /// own, because it stays as it is with more contrast, where every other word gets stronger: a control
    /// that is not available must not look available there.
    ///
    /// Token `color.role.text-disabled`.
    case textDisabled

    /// Token `color.role.text-muted`.
    case textMuted

    /// Token `color.role.warning`.
    case warning

    /// Token `color.role.warning-surface`.
    case warningSurface
}

extension DbfColorRole {
    /// The color of the role in light mode.
    var light: Color {
        switch self {
        case .accent: DbfTokens.LightRoles.accent
        case .action: DbfTokens.LightRoles.action
        case .actionHover: DbfTokens.LightRoles.actionHover
        case .background: DbfTokens.LightRoles.background
        case .border: DbfTokens.LightRoles.border
        case .borderControl: DbfTokens.LightRoles.borderControl
        case .borderDisabled: DbfTokens.LightRoles.borderDisabled
        case .calmLink: DbfTokens.LightRoles.calmLink
        case .calmLinkHover: DbfTokens.LightRoles.calmLinkHover
        case .calmLinkVisited: DbfTokens.LightRoles.calmLinkVisited
        case .codeAttribute: DbfTokens.LightRoles.codeAttribute
        case .codeKeyword: DbfTokens.LightRoles.codeKeyword
        case .codeName: DbfTokens.LightRoles.codeName
        case .codeOwnName: DbfTokens.LightRoles.codeOwnName
        case .codeValue: DbfTokens.LightRoles.codeValue
        case .emphasisAction: DbfTokens.LightRoles.emphasisAction
        case .emphasisActionHover: DbfTokens.LightRoles.emphasisActionHover
        case .emphasisBorder: DbfTokens.LightRoles.emphasisBorder
        case .emphasisFocusInText: DbfTokens.LightRoles.emphasisFocusInText
        case .emphasisLink: DbfTokens.LightRoles.emphasisLink
        case .emphasisMarker: DbfTokens.LightRoles.emphasisMarker
        case .emphasisOnAction: DbfTokens.LightRoles.emphasisOnAction
        case .emphasisOnFocusInText: DbfTokens.LightRoles.emphasisOnFocusInText
        case .emphasisOrnament: DbfTokens.LightRoles.emphasisOrnament
        case .emphasisRing: DbfTokens.LightRoles.emphasisRing
        case .emphasisShadow: DbfTokens.LightRoles.emphasisShadow
        case .emphasisText: DbfTokens.LightRoles.emphasisText
        case .emphasisTextDisabled: DbfTokens.LightRoles.emphasisTextDisabled
        case .error: DbfTokens.LightRoles.error
        case .errorSurface: DbfTokens.LightRoles.errorSurface
        case .focusInText: DbfTokens.LightRoles.focusInText
        case .focusInner: DbfTokens.LightRoles.focusInner
        case .focusOuter: DbfTokens.LightRoles.focusOuter
        case .heading: DbfTokens.LightRoles.heading
        case .important: DbfTokens.LightRoles.important
        case .importantSurface: DbfTokens.LightRoles.importantSurface
        case .info: DbfTokens.LightRoles.info
        case .infoSurface: DbfTokens.LightRoles.infoSurface
        case .link: DbfTokens.LightRoles.link
        case .linkHover: DbfTokens.LightRoles.linkHover
        case .linkVisited: DbfTokens.LightRoles.linkVisited
        case .marker: DbfTokens.LightRoles.marker
        case .onAccent: DbfTokens.LightRoles.onAccent
        case .onAction: DbfTokens.LightRoles.onAction
        case .onFocusInText: DbfTokens.LightRoles.onFocusInText
        case .onSelected: DbfTokens.LightRoles.onSelected
        case .onSelectedDisabled: DbfTokens.LightRoles.onSelectedDisabled
        case .ornament: DbfTokens.LightRoles.ornament
        case .ornamentText: DbfTokens.LightRoles.ornamentText
        case .selected: DbfTokens.LightRoles.selected
        case .selectedDisabled: DbfTokens.LightRoles.selectedDisabled
        case .selectedHover: DbfTokens.LightRoles.selectedHover
        case .shadow: DbfTokens.LightRoles.shadow
        case .success: DbfTokens.LightRoles.success
        case .successSurface: DbfTokens.LightRoles.successSurface
        case .surfaceCalm: DbfTokens.LightRoles.surfaceCalm
        case .surfaceCode: DbfTokens.LightRoles.surfaceCode
        case .surfaceDisabled: DbfTokens.LightRoles.surfaceDisabled
        case .surfaceEmphasis: DbfTokens.LightRoles.surfaceEmphasis
        case .surfaceRaised: DbfTokens.LightRoles.surfaceRaised
        case .text: DbfTokens.LightRoles.text
        case .textDisabled: DbfTokens.LightRoles.textDisabled
        case .textMuted: DbfTokens.LightRoles.textMuted
        case .warning: DbfTokens.LightRoles.warning
        case .warningSurface: DbfTokens.LightRoles.warningSurface
        }
    }

    /// The color of the role in dark mode.
    var dark: Color {
        switch self {
        case .accent: DbfTokens.DarkRoles.accent
        case .action: DbfTokens.DarkRoles.action
        case .actionHover: DbfTokens.DarkRoles.actionHover
        case .background: DbfTokens.DarkRoles.background
        case .border: DbfTokens.DarkRoles.border
        case .borderControl: DbfTokens.DarkRoles.borderControl
        case .borderDisabled: DbfTokens.DarkRoles.borderDisabled
        case .calmLink: DbfTokens.DarkRoles.calmLink
        case .calmLinkHover: DbfTokens.DarkRoles.calmLinkHover
        case .calmLinkVisited: DbfTokens.DarkRoles.calmLinkVisited
        case .codeAttribute: DbfTokens.DarkRoles.codeAttribute
        case .codeKeyword: DbfTokens.DarkRoles.codeKeyword
        case .codeName: DbfTokens.DarkRoles.codeName
        case .codeOwnName: DbfTokens.DarkRoles.codeOwnName
        case .codeValue: DbfTokens.DarkRoles.codeValue
        case .emphasisAction: DbfTokens.DarkRoles.emphasisAction
        case .emphasisActionHover: DbfTokens.DarkRoles.emphasisActionHover
        case .emphasisBorder: DbfTokens.DarkRoles.emphasisBorder
        case .emphasisFocusInText: DbfTokens.DarkRoles.emphasisFocusInText
        case .emphasisLink: DbfTokens.DarkRoles.emphasisLink
        case .emphasisMarker: DbfTokens.DarkRoles.emphasisMarker
        case .emphasisOnAction: DbfTokens.DarkRoles.emphasisOnAction
        case .emphasisOnFocusInText: DbfTokens.DarkRoles.emphasisOnFocusInText
        case .emphasisOrnament: DbfTokens.DarkRoles.emphasisOrnament
        case .emphasisRing: DbfTokens.DarkRoles.emphasisRing
        case .emphasisShadow: DbfTokens.DarkRoles.emphasisShadow
        case .emphasisText: DbfTokens.DarkRoles.emphasisText
        case .emphasisTextDisabled: DbfTokens.DarkRoles.emphasisTextDisabled
        case .error: DbfTokens.DarkRoles.error
        case .errorSurface: DbfTokens.DarkRoles.errorSurface
        case .focusInText: DbfTokens.DarkRoles.focusInText
        case .focusInner: DbfTokens.DarkRoles.focusInner
        case .focusOuter: DbfTokens.DarkRoles.focusOuter
        case .heading: DbfTokens.DarkRoles.heading
        case .important: DbfTokens.DarkRoles.important
        case .importantSurface: DbfTokens.DarkRoles.importantSurface
        case .info: DbfTokens.DarkRoles.info
        case .infoSurface: DbfTokens.DarkRoles.infoSurface
        case .link: DbfTokens.DarkRoles.link
        case .linkHover: DbfTokens.DarkRoles.linkHover
        case .linkVisited: DbfTokens.DarkRoles.linkVisited
        case .marker: DbfTokens.DarkRoles.marker
        case .onAccent: DbfTokens.DarkRoles.onAccent
        case .onAction: DbfTokens.DarkRoles.onAction
        case .onFocusInText: DbfTokens.DarkRoles.onFocusInText
        case .onSelected: DbfTokens.DarkRoles.onSelected
        case .onSelectedDisabled: DbfTokens.DarkRoles.onSelectedDisabled
        case .ornament: DbfTokens.DarkRoles.ornament
        case .ornamentText: DbfTokens.DarkRoles.ornamentText
        case .selected: DbfTokens.DarkRoles.selected
        case .selectedDisabled: DbfTokens.DarkRoles.selectedDisabled
        case .selectedHover: DbfTokens.DarkRoles.selectedHover
        case .shadow: DbfTokens.DarkRoles.shadow
        case .success: DbfTokens.DarkRoles.success
        case .successSurface: DbfTokens.DarkRoles.successSurface
        case .surfaceCalm: DbfTokens.DarkRoles.surfaceCalm
        case .surfaceCode: DbfTokens.DarkRoles.surfaceCode
        case .surfaceDisabled: DbfTokens.DarkRoles.surfaceDisabled
        case .surfaceEmphasis: DbfTokens.DarkRoles.surfaceEmphasis
        case .surfaceRaised: DbfTokens.DarkRoles.surfaceRaised
        case .text: DbfTokens.DarkRoles.text
        case .textDisabled: DbfTokens.DarkRoles.textDisabled
        case .textMuted: DbfTokens.DarkRoles.textMuted
        case .warning: DbfTokens.DarkRoles.warning
        case .warningSurface: DbfTokens.DarkRoles.warningSurface
        }
    }

    /// The color of the role in light mode with more contrast.
    var lightWithMoreContrast: Color {
        switch self {
        case .accent: DbfTokens.LightRolesMoreContrast.accent
        case .action: DbfTokens.LightRolesMoreContrast.action
        case .actionHover: DbfTokens.LightRolesMoreContrast.actionHover
        case .background: DbfTokens.LightRolesMoreContrast.background
        case .border: DbfTokens.LightRolesMoreContrast.border
        case .borderControl: DbfTokens.LightRolesMoreContrast.borderControl
        case .borderDisabled: DbfTokens.LightRolesMoreContrast.borderDisabled
        case .calmLink: DbfTokens.LightRolesMoreContrast.calmLink
        case .calmLinkHover: DbfTokens.LightRolesMoreContrast.calmLinkHover
        case .calmLinkVisited: DbfTokens.LightRolesMoreContrast.calmLinkVisited
        case .codeAttribute: DbfTokens.LightRolesMoreContrast.codeAttribute
        case .codeKeyword: DbfTokens.LightRolesMoreContrast.codeKeyword
        case .codeName: DbfTokens.LightRolesMoreContrast.codeName
        case .codeOwnName: DbfTokens.LightRolesMoreContrast.codeOwnName
        case .codeValue: DbfTokens.LightRolesMoreContrast.codeValue
        case .emphasisAction: DbfTokens.LightRolesMoreContrast.emphasisAction
        case .emphasisActionHover: DbfTokens.LightRolesMoreContrast.emphasisActionHover
        case .emphasisBorder: DbfTokens.LightRolesMoreContrast.emphasisBorder
        case .emphasisFocusInText: DbfTokens.LightRolesMoreContrast.emphasisFocusInText
        case .emphasisLink: DbfTokens.LightRolesMoreContrast.emphasisLink
        case .emphasisMarker: DbfTokens.LightRolesMoreContrast.emphasisMarker
        case .emphasisOnAction: DbfTokens.LightRolesMoreContrast.emphasisOnAction
        case .emphasisOnFocusInText: DbfTokens.LightRolesMoreContrast.emphasisOnFocusInText
        case .emphasisOrnament: DbfTokens.LightRolesMoreContrast.emphasisOrnament
        case .emphasisRing: DbfTokens.LightRolesMoreContrast.emphasisRing
        case .emphasisShadow: DbfTokens.LightRolesMoreContrast.emphasisShadow
        case .emphasisText: DbfTokens.LightRolesMoreContrast.emphasisText
        case .emphasisTextDisabled: DbfTokens.LightRolesMoreContrast.emphasisTextDisabled
        case .error: DbfTokens.LightRolesMoreContrast.error
        case .errorSurface: DbfTokens.LightRolesMoreContrast.errorSurface
        case .focusInText: DbfTokens.LightRolesMoreContrast.focusInText
        case .focusInner: DbfTokens.LightRolesMoreContrast.focusInner
        case .focusOuter: DbfTokens.LightRolesMoreContrast.focusOuter
        case .heading: DbfTokens.LightRolesMoreContrast.heading
        case .important: DbfTokens.LightRolesMoreContrast.important
        case .importantSurface: DbfTokens.LightRolesMoreContrast.importantSurface
        case .info: DbfTokens.LightRolesMoreContrast.info
        case .infoSurface: DbfTokens.LightRolesMoreContrast.infoSurface
        case .link: DbfTokens.LightRolesMoreContrast.link
        case .linkHover: DbfTokens.LightRolesMoreContrast.linkHover
        case .linkVisited: DbfTokens.LightRolesMoreContrast.linkVisited
        case .marker: DbfTokens.LightRolesMoreContrast.marker
        case .onAccent: DbfTokens.LightRolesMoreContrast.onAccent
        case .onAction: DbfTokens.LightRolesMoreContrast.onAction
        case .onFocusInText: DbfTokens.LightRolesMoreContrast.onFocusInText
        case .onSelected: DbfTokens.LightRolesMoreContrast.onSelected
        case .onSelectedDisabled: DbfTokens.LightRolesMoreContrast.onSelectedDisabled
        case .ornament: DbfTokens.LightRolesMoreContrast.ornament
        case .ornamentText: DbfTokens.LightRolesMoreContrast.ornamentText
        case .selected: DbfTokens.LightRolesMoreContrast.selected
        case .selectedDisabled: DbfTokens.LightRolesMoreContrast.selectedDisabled
        case .selectedHover: DbfTokens.LightRolesMoreContrast.selectedHover
        case .shadow: DbfTokens.LightRolesMoreContrast.shadow
        case .success: DbfTokens.LightRolesMoreContrast.success
        case .successSurface: DbfTokens.LightRolesMoreContrast.successSurface
        case .surfaceCalm: DbfTokens.LightRolesMoreContrast.surfaceCalm
        case .surfaceCode: DbfTokens.LightRolesMoreContrast.surfaceCode
        case .surfaceDisabled: DbfTokens.LightRolesMoreContrast.surfaceDisabled
        case .surfaceEmphasis: DbfTokens.LightRolesMoreContrast.surfaceEmphasis
        case .surfaceRaised: DbfTokens.LightRolesMoreContrast.surfaceRaised
        case .text: DbfTokens.LightRolesMoreContrast.text
        case .textDisabled: DbfTokens.LightRolesMoreContrast.textDisabled
        case .textMuted: DbfTokens.LightRolesMoreContrast.textMuted
        case .warning: DbfTokens.LightRolesMoreContrast.warning
        case .warningSurface: DbfTokens.LightRolesMoreContrast.warningSurface
        }
    }

    /// The color of the role in dark mode with more contrast.
    var darkWithMoreContrast: Color {
        switch self {
        case .accent: DbfTokens.DarkRolesMoreContrast.accent
        case .action: DbfTokens.DarkRolesMoreContrast.action
        case .actionHover: DbfTokens.DarkRolesMoreContrast.actionHover
        case .background: DbfTokens.DarkRolesMoreContrast.background
        case .border: DbfTokens.DarkRolesMoreContrast.border
        case .borderControl: DbfTokens.DarkRolesMoreContrast.borderControl
        case .borderDisabled: DbfTokens.DarkRolesMoreContrast.borderDisabled
        case .calmLink: DbfTokens.DarkRolesMoreContrast.calmLink
        case .calmLinkHover: DbfTokens.DarkRolesMoreContrast.calmLinkHover
        case .calmLinkVisited: DbfTokens.DarkRolesMoreContrast.calmLinkVisited
        case .codeAttribute: DbfTokens.DarkRolesMoreContrast.codeAttribute
        case .codeKeyword: DbfTokens.DarkRolesMoreContrast.codeKeyword
        case .codeName: DbfTokens.DarkRolesMoreContrast.codeName
        case .codeOwnName: DbfTokens.DarkRolesMoreContrast.codeOwnName
        case .codeValue: DbfTokens.DarkRolesMoreContrast.codeValue
        case .emphasisAction: DbfTokens.DarkRolesMoreContrast.emphasisAction
        case .emphasisActionHover: DbfTokens.DarkRolesMoreContrast.emphasisActionHover
        case .emphasisBorder: DbfTokens.DarkRolesMoreContrast.emphasisBorder
        case .emphasisFocusInText: DbfTokens.DarkRolesMoreContrast.emphasisFocusInText
        case .emphasisLink: DbfTokens.DarkRolesMoreContrast.emphasisLink
        case .emphasisMarker: DbfTokens.DarkRolesMoreContrast.emphasisMarker
        case .emphasisOnAction: DbfTokens.DarkRolesMoreContrast.emphasisOnAction
        case .emphasisOnFocusInText: DbfTokens.DarkRolesMoreContrast.emphasisOnFocusInText
        case .emphasisOrnament: DbfTokens.DarkRolesMoreContrast.emphasisOrnament
        case .emphasisRing: DbfTokens.DarkRolesMoreContrast.emphasisRing
        case .emphasisShadow: DbfTokens.DarkRolesMoreContrast.emphasisShadow
        case .emphasisText: DbfTokens.DarkRolesMoreContrast.emphasisText
        case .emphasisTextDisabled: DbfTokens.DarkRolesMoreContrast.emphasisTextDisabled
        case .error: DbfTokens.DarkRolesMoreContrast.error
        case .errorSurface: DbfTokens.DarkRolesMoreContrast.errorSurface
        case .focusInText: DbfTokens.DarkRolesMoreContrast.focusInText
        case .focusInner: DbfTokens.DarkRolesMoreContrast.focusInner
        case .focusOuter: DbfTokens.DarkRolesMoreContrast.focusOuter
        case .heading: DbfTokens.DarkRolesMoreContrast.heading
        case .important: DbfTokens.DarkRolesMoreContrast.important
        case .importantSurface: DbfTokens.DarkRolesMoreContrast.importantSurface
        case .info: DbfTokens.DarkRolesMoreContrast.info
        case .infoSurface: DbfTokens.DarkRolesMoreContrast.infoSurface
        case .link: DbfTokens.DarkRolesMoreContrast.link
        case .linkHover: DbfTokens.DarkRolesMoreContrast.linkHover
        case .linkVisited: DbfTokens.DarkRolesMoreContrast.linkVisited
        case .marker: DbfTokens.DarkRolesMoreContrast.marker
        case .onAccent: DbfTokens.DarkRolesMoreContrast.onAccent
        case .onAction: DbfTokens.DarkRolesMoreContrast.onAction
        case .onFocusInText: DbfTokens.DarkRolesMoreContrast.onFocusInText
        case .onSelected: DbfTokens.DarkRolesMoreContrast.onSelected
        case .onSelectedDisabled: DbfTokens.DarkRolesMoreContrast.onSelectedDisabled
        case .ornament: DbfTokens.DarkRolesMoreContrast.ornament
        case .ornamentText: DbfTokens.DarkRolesMoreContrast.ornamentText
        case .selected: DbfTokens.DarkRolesMoreContrast.selected
        case .selectedDisabled: DbfTokens.DarkRolesMoreContrast.selectedDisabled
        case .selectedHover: DbfTokens.DarkRolesMoreContrast.selectedHover
        case .shadow: DbfTokens.DarkRolesMoreContrast.shadow
        case .success: DbfTokens.DarkRolesMoreContrast.success
        case .successSurface: DbfTokens.DarkRolesMoreContrast.successSurface
        case .surfaceCalm: DbfTokens.DarkRolesMoreContrast.surfaceCalm
        case .surfaceCode: DbfTokens.DarkRolesMoreContrast.surfaceCode
        case .surfaceDisabled: DbfTokens.DarkRolesMoreContrast.surfaceDisabled
        case .surfaceEmphasis: DbfTokens.DarkRolesMoreContrast.surfaceEmphasis
        case .surfaceRaised: DbfTokens.DarkRolesMoreContrast.surfaceRaised
        case .text: DbfTokens.DarkRolesMoreContrast.text
        case .textDisabled: DbfTokens.DarkRolesMoreContrast.textDisabled
        case .textMuted: DbfTokens.DarkRolesMoreContrast.textMuted
        case .warning: DbfTokens.DarkRolesMoreContrast.warning
        case .warningSurface: DbfTokens.DarkRolesMoreContrast.warningSurface
        }
    }
}
