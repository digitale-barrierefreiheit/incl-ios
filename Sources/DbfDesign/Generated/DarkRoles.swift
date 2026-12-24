import SwiftUI

/// Written by `Scripts/import-design-system.sh` from the tokens of the design system.
extension DbfTokens {
    /// The colors in dark mode, named after what they are for.
    public enum DarkRoles {
        /// Token `color.role.accent`.
        public static let accent = Colors.brandYellow

        /// Token `color.role.action`.
        public static let action = Colors.blue300

        /// Token `color.role.action-hover`.
        public static let actionHover = Colors.blue200

        /// Token `color.role.background`.
        public static let background = Colors.neutral950

        /// Token `color.role.border`.
        public static let border = Colors.neutral700

        /// Token `color.role.border-control`.
        public static let borderControl = Colors.neutral400

        /// Token `color.role.border-disabled`.
        public static let borderDisabled = Colors.neutral700

        /// Links on the calm surface (navy in light mode: 7:1 on pale blue).
        ///
        /// Token `color.role.calm-link`.
        public static let calmLink = Colors.blue300

        /// Links on the calm surface and in notices under a pointer: one step darker than calm-link in light
        /// mode, as link-hover is than link; white in dark mode.
        ///
        /// Token `color.role.calm-link-hover`.
        public static let calmLinkHover = Colors.neutral0

        /// Token `color.role.calm-link-visited`.
        public static let calmLinkVisited = Colors.blueMuted300

        /// Token `color.role.code-attribute`.
        public static let codeAttribute = Colors.codeBrown300

        /// Token `color.role.code-keyword`.
        public static let codeKeyword = Colors.codeViolet300

        /// Token `color.role.code-name`.
        public static let codeName = Colors.codeRaspberry300

        /// Token `color.role.code-own-name`.
        public static let codeOwnName = Colors.blue300

        /// Token `color.role.code-value`.
        public static let codeValue = Colors.codeMoss300

        /// Token `color.role.emphasis-action`.
        public static let emphasisAction = Colors.blue300

        /// Token `color.role.emphasis-action-hover`.
        public static let emphasisActionHover = Colors.blue200

        /// Token `color.role.emphasis-border`.
        public static let emphasisBorder = Colors.blueMuted600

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

        /// Token `color.role.emphasis-on-focus-in-text`.
        public static let emphasisOnFocusInText = Colors.neutral950

        /// Token `color.role.emphasis-ornament`.
        public static let emphasisOrnament = Colors.brandYellow

        /// Token `color.role.emphasis-ring`.
        public static let emphasisRing = Colors.blue800

        /// Token `color.role.emphasis-shadow`.
        public static let emphasisShadow = Colors.blue800

        /// Token `color.role.emphasis-text`.
        public static let emphasisText = Colors.neutral0

        /// Token `color.role.emphasis-text-disabled`.
        public static let emphasisTextDisabled = Colors.neutral300

        /// Token `color.role.error`.
        public static let error = Colors.red300

        /// Token `color.role.error-surface`.
        public static let errorSurface = Colors.neutral900

        /// Token `color.role.focus-in-text`.
        public static let focusInText = Colors.brandYellow

        /// Token `color.role.focus-inner`.
        public static let focusInner = Colors.brandYellow

        /// Token `color.role.focus-outer`.
        public static let focusOuter = Colors.neutral950

        /// Token `color.role.heading`.
        public static let heading = Colors.neutral50

        /// Bar and symbol of an important notice: colours of the brand, the navy of the website on light
        /// surfaces and paper, the yellow of the logo in dark mode; its word stays in the text color (D-036,
        /// D-040).
        ///
        /// Token `color.role.important`.
        public static let important = Colors.brandYellow

        /// Surface of an important notice: as calm as the other four types, in neutral instead of a hue of
        /// its own; its content keeps the calm roles (D-040).
        ///
        /// Token `color.role.important-surface`.
        public static let importantSurface = Colors.neutral900

        /// Token `color.role.info`.
        public static let info = Colors.blue300

        /// Token `color.role.info-surface`.
        public static let infoSurface = Colors.neutral900

        /// Token `color.role.link`.
        public static let link = Colors.blue300

        /// Token `color.role.link-hover`.
        public static let linkHover = Colors.neutral0

        /// Token `color.role.link-visited`.
        public static let linkVisited = Colors.blueMuted300

        /// Marker stripe behind text; the text keeps its color and reaches 7:1 on it.
        ///
        /// Token `color.role.marker`.
        public static let marker = Colors.yellow800

        /// Token `color.role.on-accent`.
        public static let onAccent = Colors.neutral950

        /// Token `color.role.on-action`.
        public static let onAction = Colors.neutral950

        /// Token `color.role.on-focus-in-text`.
        public static let onFocusInText = Colors.neutral950

        /// Token `color.role.on-selected`.
        public static let onSelected = Colors.neutral950

        /// Token `color.role.on-selected-disabled`.
        public static let onSelectedDisabled = Colors.neutral950

        /// Token `color.role.ornament`.
        public static let ornament = Colors.blue300

        /// Token `color.role.ornament-text`.
        public static let ornamentText = Colors.blue300

        /// Token `color.role.selected`.
        public static let selected = Colors.blue300

        /// Token `color.role.selected-disabled`.
        public static let selectedDisabled = Colors.neutral500

        /// Token `color.role.selected-hover`.
        public static let selectedHover = Colors.blue200

        /// Token `color.role.shadow`.
        public static let shadow = Colors.neutral800

        /// Token `color.role.success`.
        public static let success = Colors.green300

        /// Token `color.role.success-surface`.
        public static let successSurface = Colors.neutral900

        /// Token `color.role.surface-calm`.
        public static let surfaceCalm = Colors.neutral900

        /// Token `color.role.surface-code`.
        public static let surfaceCode = Colors.neutral900

        /// Token `color.role.surface-disabled`.
        public static let surfaceDisabled = Colors.neutral900

        /// Token `color.role.surface-emphasis`.
        public static let surfaceEmphasis = Colors.blue900

        /// Token `color.role.surface-raised`.
        public static let surfaceRaised = Colors.neutral900

        /// Token `color.role.text`.
        public static let text = Colors.brandGrayLight

        /// Token `color.role.text-disabled`.
        public static let textDisabled = Colors.neutral300

        /// Token `color.role.text-muted`.
        public static let textMuted = Colors.neutral300

        /// Token `color.role.warning`.
        public static let warning = Colors.amber300

        /// Token `color.role.warning-surface`.
        public static let warningSurface = Colors.neutral900
    }
}
