import SwiftUI

/// Written by `Scripts/import-design-system.sh` from the tokens of the design system.
extension DbfTokens {
    /// The colors in light mode, named after what they are for.
    public enum LightRoles {
        /// Token `color.role.accent`.
        public static let accent = Colors.brandYellow

        /// Token `color.role.action`.
        public static let action = Colors.blue700

        /// Token `color.role.action-hover`.
        public static let actionHover = Colors.blue800

        /// Token `color.role.background`.
        public static let background = Colors.neutral0

        /// Token `color.role.border`.
        public static let border = Colors.neutral300

        /// Token `color.role.border-control`.
        public static let borderControl = Colors.neutral600

        /// Frame of a control that is not available, and the segments of a ring that are not filled yet: the
        /// gray of `border`. A role of its own, because with more contrast separators take the gray that the
        /// frames of controls have otherwise, and a control that is not available would look available.
        ///
        /// Token `color.role.border-disabled`.
        public static let borderDisabled = Colors.neutral300

        /// Links on the calm surface (navy in light mode: 7:1 on pale blue).
        ///
        /// Token `color.role.calm-link`.
        public static let calmLink = Colors.blue800

        /// Links on the calm surface and in notices under a pointer: one step darker than calm-link in light
        /// mode, as link-hover is than link; white in dark mode.
        ///
        /// Token `color.role.calm-link-hover`.
        public static let calmLinkHover = Colors.blue900

        /// Visited links on the calm surface and in notices: the washed-out twin of `calm-link` (9.6:1 on
        /// Blau 75); in dark mode the one of Blau 300.
        ///
        /// Token `color.role.calm-link-visited`.
        public static let calmLinkVisited = Colors.blueMuted800

        /// Attributes, properties and parameters in code samples, one color in every language, so that the
        /// samples of a component can be compared across platforms.
        ///
        /// Token `color.role.code-attribute`.
        public static let codeAttribute = Colors.codeBrown700

        /// Keywords in code samples: words of the language and its fixed values, such as `val`, `@apply`,
        /// `true` and `nil`.
        ///
        /// Token `color.role.code-keyword`.
        public static let codeKeyword = Colors.codeViolet700

        /// Names that a language or platform brings, in code samples: elements, types and functions.
        ///
        /// Token `color.role.code-name`.
        public static let codeName = Colors.codeRaspberry700

        /// Names of the design system in code samples – classes, components and tokens –, in the blue of the
        /// logo and in semibold, so that they stand out from what a language or platform brings.
        ///
        /// Token `color.role.code-own-name`.
        public static let codeOwnName = Colors.blue700

        /// Texts and numbers in code samples.
        ///
        /// Token `color.role.code-value`.
        public static let codeValue = Colors.codeMoss700

        /// Token `color.role.emphasis-action`.
        public static let emphasisAction = Colors.blue300

        /// Token `color.role.emphasis-action-hover`.
        public static let emphasisActionHover = Colors.blue200

        /// Lines on the emphasis surface, which `roles-emphasis` hands to its content as `border`: a
        /// washed-out blue, as strong as white at about a third of its opacity (2.9 : 1, in dark mode 2.8 :
        /// 1), but opaque, so that lines that cross show no dots and apps can use it too. Also the frame of a
        /// control that is not available there.
        ///
        /// Token `color.role.emphasis-border`.
        public static let emphasisBorder = Colors.blueMuted500

        /// Focus of a link in running text on the emphasis surface, as `focus-in-text` elsewhere: yellow in
        /// both modes, since the surface is dark in both.
        ///
        /// Token `color.role.emphasis-focus-in-text`.
        public static let emphasisFocusInText = Colors.brandYellow

        /// Token `color.role.emphasis-link`.
        public static let emphasisLink = Colors.neutral0

        /// Marker stripe behind white text on the emphasis surface.
        ///
        /// Token `color.role.emphasis-marker`.
        public static let emphasisMarker = Colors.yellow700

        /// Token `color.role.emphasis-on-action`.
        public static let emphasisOnAction = Colors.neutral950

        /// Focus of a link in running text on the emphasis surface, as `on-focus-in-text` elsewhere (14.2 : 1
        /// on `emphasis-focus-in-text`; white text on it 17.6 : 1).
        ///
        /// Token `color.role.emphasis-on-focus-in-text`.
        public static let emphasisOnFocusInText = Colors.neutral950

        /// Ornaments and numerals on the emphasis surface.
        ///
        /// Token `color.role.emphasis-ornament`.
        public static let emphasisOrnament = Colors.brandYellow

        /// Ring motif shining through the emphasis surface (decorative, deliberately low contrast).
        ///
        /// Token `color.role.emphasis-ring`.
        public static let emphasisRing = Colors.blue700

        /// Crisp shadow of an emphasis card that stands apart, which `roles-emphasis` hands to the card as
        /// its `shadow`: in light mode the gray of every other card's shadow, in dark mode Blue 800, a step
        /// lighter than the card's Blue 900. There the offset reads as a lighter edge of the navy layer in
        /// its own hue, not as a shadow cast by the light of „Ebenen“; a gray edge behind navy looked like a
        /// plate out of register. In dark mode it differs from the page by 1.6 : 1, as the shadow of other
        /// cards does, and from the card by 1.3 : 1; in light mode it is the shadow of other cards. Paper
        /// shows no shadow.
        ///
        /// Token `color.role.emphasis-shadow`.
        public static let emphasisShadow = Colors.neutral200

        /// Token `color.role.emphasis-text`.
        public static let emphasisText = Colors.neutral0

        /// Words of a button that is not available on the emphasis surface, which `roles-emphasis` hands to
        /// its content as `text-disabled`: the gray of dark mode in both modes, since the surface is dark in
        /// both (5.8 : 1, in dark mode 7.6 : 1).
        ///
        /// Token `color.role.emphasis-text-disabled`.
        public static let emphasisTextDisabled = Colors.neutral300

        /// Token `color.role.error`.
        public static let error = Colors.red700

        /// Token `color.role.error-surface`.
        public static let errorSurface = Colors.red100

        /// Focus of a link in running text: in Jetpack Compose its fill, on websites the inner line of its
        /// focus ring, which stands out from the surface. Neutral 950 on light surfaces, yellow in dark mode
        /// and on the emphasis surface (`emphasis-focus-in-text`).
        ///
        /// Token `color.role.focus-in-text`.
        public static let focusInText = Colors.neutral950

        /// Inner line of the focus ring around a control: dark in light and in dark mode. On a dark page it
        /// looks like a gap, which keeps the yellow line apart from a light blue fill (1.5 : 1 beside each
        /// other).
        ///
        /// Token `color.role.focus-inner`.
        public static let focusInner = Colors.neutral950

        /// Outer line of the focus ring around a control: yellow in light and in dark mode. It shows the
        /// focus on dark surfaces, the inner line on light ones.
        ///
        /// Token `color.role.focus-outer`.
        public static let focusOuter = Colors.brandYellow

        /// Token `color.role.heading`.
        public static let heading = Colors.blue800

        /// Bar and symbol of an important notice: colours of the brand, the navy of the website on light
        /// surfaces and paper, the yellow of the logo in dark mode; its word stays in the text color.
        ///
        /// Token `color.role.important`.
        public static let important = Colors.blue800

        /// Surface of an important notice: as calm as the other four types, in neutral instead of a hue of
        /// its own; its content keeps the calm roles.
        ///
        /// Token `color.role.important-surface`.
        public static let importantSurface = Colors.neutral50

        /// Token `color.role.info`.
        public static let info = Colors.blue700

        /// Token `color.role.info-surface`.
        public static let infoSurface = Colors.blue75

        /// Token `color.role.link`.
        public static let link = Colors.blue700

        /// Token `color.role.link-hover`.
        public static let linkHover = Colors.blue800

        /// Visited links in running text and in link lists: a washed-out twin of `link` at its lightness,
        /// 7.7:1 on white. Navigation, calls to action, buttons and the titles of cards keep no visited
        /// state. Surfaces set it with their other link roles.
        ///
        /// Token `color.role.link-visited`.
        public static let linkVisited = Colors.blueMuted700

        /// Marker stripe behind text; the text keeps its color and reaches 7:1 on it.
        ///
        /// Token `color.role.marker`.
        public static let marker = Colors.brandYellow

        /// Token `color.role.on-accent`.
        public static let onAccent = Colors.brandAnthracite

        /// Token `color.role.on-action`.
        public static let onAction = Colors.neutral0

        /// Focus of a link in running text: in Jetpack Compose its text, underline and symbols on
        /// `focus-in-text` (14.2 : 1), on websites the outer line of its focus ring, on which the text after
        /// the link stays readable (10.6 : 1, in dark mode 13.7 : 1).
        ///
        /// Token `color.role.on-focus-in-text`.
        public static let onFocusInText = Colors.brandYellow

        /// Words, symbol and check mark on a toggle button or a segment that is on and on the chosen
        /// possibility in the open list of a dropdown, knob and check mark of a switch that is on, and the
        /// number in the box of a Pagination.
        ///
        /// Token `color.role.on-selected`.
        public static let onSelected = Colors.neutral0

        /// Words, symbol and check mark on a toggle button, a segment or a checkbox that is on but not
        /// available, and knob and check mark of such a switch.
        ///
        /// Token `color.role.on-selected-disabled`.
        public static let onSelectedDisabled = Colors.neutral0

        /// Shapes from the logo next to text – kicker stripe, quotation line, list markers – the lines around
        /// a callout, and the bars that mark what is current: the page in the navigations. Those bars carry a
        /// state, and the lines around a callout show what belongs together, so the role keeps 3 : 1 on the
        /// background and on the calm surface (non-text, tests/unit/contrast.spec.ts).
        ///
        /// Token `color.role.ornament`.
        public static let ornament = Colors.brandBlue

        /// Numerals set as ornament, e.g. step numbers (text, ≥ 7:1).
        ///
        /// Token `color.role.ornament-text`.
        public static let ornamentText = Colors.blue700

        /// Surface of a toggle button or a segment that is on: the blue of the buttons, inside its own frame,
        /// with nothing between them. Also the track of a switch that is on and the surface of the chosen
        /// possibility in the open list of a dropdown, and the box around the number of the current page in a
        /// variant of the Pagination. Blue is the color of „on“ throughout, as in the box of a checked
        /// checkbox and the dot of a radio button. A role of its own beside `action`, so that apps can tell a
        /// chosen option from an action. It carries white words at 7.7 : 1 and stands out from the page by as
        /// much; the frame in the color of controls and the height of 44 px tell it from the primary button.
        /// No button without a direction, rounded at both ends like it, stands beside toggle buttons: a
        /// primary one would look almost like one that is on, a secondary one like one that is off. It prints
        /// where these controls do, in forms and in the examples of the manual, because a toggle button with
        /// a symbol has no check mark, and neither has a switch unless its page chooses it.
        ///
        /// Token `color.role.selected`.
        public static let selected = Colors.blue700

        /// Surface of a toggle button, a segment or a checkbox that is on but not available, and of a switch,
        /// and the knob of such a switch that is off: the fill stays and loses its color. It stands out by
        /// 4.3 : 1 from one that is off and not available, in dark mode by 3.7 : 1, so that people see at a
        /// glance what was chosen, also without a check mark. On paper a checkbox has no fill. With more
        /// contrast it stays as it is: a step further it would come closer to the blue of one that is
        /// available, 1.4 : 1 instead of 1.5 : 1, while now the two are 2.1 : 1 apart, in dark mode 2.7 : 1.
        ///
        /// Token `color.role.selected-disabled`.
        public static let selectedDisabled = Colors.neutral600

        /// A toggle button that is on, under a pointer: a step darker, in dark mode a step lighter, like the
        /// primary button; so do a switch and the box in a Pagination. A chosen segment does not change,
        /// since choosing it again does nothing.
        ///
        /// Token `color.role.selected-hover`.
        public static let selectedHover = Colors.blue800

        /// Crisp shadow of every card that stands apart, a decoration: a step closer to the page than the
        /// separators (`border`), which frame a plain card, so that the shadow stays subtle and shy; the link
        /// of a card is known by the underline of its title, not by the shadow. Neutral 200 in light mode;
        /// Neutral 800 in dark mode, lighter than the card, where it reads as a lighter edge of the layer,
        /// because a darker shadow would vanish on Neutral 950. Paper shows no shadow.
        ///
        /// Token `color.role.shadow`.
        public static let shadow = Colors.neutral200

        /// Token `color.role.success`.
        public static let success = Colors.green700

        /// Token `color.role.success-surface`.
        public static let successSurface = Colors.green100

        /// Token `color.role.surface-calm`.
        public static let surfaceCalm = Colors.blue75

        /// Background of code examples.
        ///
        /// Token `color.role.surface-code`.
        public static let surfaceCode = Colors.neutral50

        /// Surface of text fields, text areas, dropdowns, empty checkboxes, radio buttons, primary buttons
        /// and of toggle buttons, segments and switches that are off, while they are not available
        /// (disabled): a pale gray, on which `text-disabled` keeps 6.5 : 1 in light mode and 7.6 : 1 in dark
        /// mode, although WCAG exempts disabled controls. The emphasis surface sets it to itself, because a
        /// pale gray would glare there. Read-only fields have no surface; they look like text.
        ///
        /// Token `color.role.surface-disabled`.
        public static let surfaceDisabled = Colors.neutral100

        /// Token `color.role.surface-emphasis`.
        public static let surfaceEmphasis = Colors.blue800

        /// Surface of a plain card: the page background in light mode and on paper; Neutral 900 in dark mode,
        /// a step lighter than the page (1.24 : 1); its frame (`border`) carries the edge. Also of the open
        /// list of a dropdown, which lies above the page; its frame is `border-control`.
        ///
        /// Token `color.role.surface-raised`.
        public static let surfaceRaised = Colors.neutral0

        /// Token `color.role.text`.
        public static let text = Colors.brandAnthracite

        /// Words, symbols and marks of a control that is not available: the gray of `text-muted`. A role of
        /// its own, because it stays as it is with more contrast, where every other word gets stronger: a
        /// control that is not available must not look available there.
        ///
        /// Token `color.role.text-disabled`.
        public static let textDisabled = Colors.neutral700

        /// Token `color.role.text-muted`.
        public static let textMuted = Colors.neutral700

        /// Token `color.role.warning`.
        public static let warning = Colors.amber700

        /// Token `color.role.warning-surface`.
        public static let warningSurface = Colors.amber100
    }
}
