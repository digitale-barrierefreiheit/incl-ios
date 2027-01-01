import SwiftUI

/// Written by `Scripts/import-design-system.sh` from the tokens of the design system.
extension DbfTokens {
    /// The colors from which the roles are made. Take a role instead wherever there is one.
    public enum Colors {
        /// Token `color.amber.100`.
        public static let amber100 = Color(hex: 0xFFF3D3)

        /// Token `color.amber.300`.
        public static let amber300 = Color(hex: 0xFEC766)

        /// Warning text (7.1:1). Brand yellow never means warning.
        ///
        /// Token `color.amber.700`.
        public static let amber700 = Color(hex: 0x854A00)

        /// Token `color.blue.50`.
        public static let blue50 = Color(hex: 0xEDF7FF)

        /// Website's pale blue band (between 50 and 100).
        ///
        /// Token `color.blue.75`.
        public static let blue75 = Color(hex: 0xE8F3FC)

        /// Token `color.blue.100`.
        public static let blue100 = Color(hex: 0xDAEEFF)

        /// Token `color.blue.200`.
        public static let blue200 = Color(hex: 0xB8DFFE)

        /// Website's light blue: links and actions in dark mode.
        ///
        /// Token `color.blue.300`.
        public static let blue300 = Color(hex: 0x8CC4F0)

        /// Token `color.blue.400`.
        public static let blue400 = Color(hex: 0x60A3E6)

        /// Token `color.blue.500`.
        public static let blue500 = Color(hex: 0x3887D0)

        /// Token `color.blue.600`.
        public static let blue600 = Colors.brandBlue

        /// Links and primary actions on light backgrounds (7.7:1).
        ///
        /// Token `color.blue.700`.
        public static let blue700 = Color(hex: 0x11558E)

        /// Navy: emphasis bands, headings.
        ///
        /// Token `color.blue.800`.
        public static let blue800 = Color(hex: 0x0D3F6B)

        /// Token `color.blue.900`.
        public static let blue900 = Color(hex: 0x0A2C4B)

        /// Token `color.blue.950`.
        public static let blue950 = Color(hex: 0x061C31)

        /// Visited links in dark mode with more contrast (12.5:1 on Neutral 950).
        ///
        /// Token `color.blue-muted.200`.
        public static let blueMuted200 = Color(hex: 0xCCDBE9)

        /// Visited links in dark mode (9.4:1 on Neutral 950, 7.6:1 on Neutral 900).
        ///
        /// Token `color.blue-muted.300`.
        public static let blueMuted300 = Color(hex: 0xAAC0D3)

        /// Lines on the emphasis surface with more contrast (5.3:1 on Blau 900).
        ///
        /// Token `color.blue-muted.400`.
        public static let blueMuted400 = Color(hex: 0x87A1BD)

        /// Lines on the emphasis surface in light mode (2.9:1 on Blau 800).
        ///
        /// Token `color.blue-muted.500`.
        public static let blueMuted500 = Color(hex: 0x6986A4)

        /// Lines on the emphasis surface in dark mode (2.8:1 on Blau 900).
        ///
        /// Token `color.blue-muted.600`.
        public static let blueMuted600 = Color(hex: 0x54718E)

        /// Visited links on light backgrounds (7.7:1 on white).
        ///
        /// Token `color.blue-muted.700`.
        public static let blueMuted700 = Color(hex: 0x3F556B)

        /// Visited links on the calm surface and in notices (9.6:1 on Blau 75).
        ///
        /// Token `color.blue-muted.800`.
        public static let blueMuted800 = Color(hex: 0x2B3F54)

        /// Visited links on the calm surface and in notices with more contrast (12.6:1 on Blau 75).
        ///
        /// Token `color.blue-muted.900`.
        public static let blueMuted900 = Color(hex: 0x1E2C3B)

        /// Logo anthracite: text, dark surfaces.
        ///
        /// Token `color.brand.anthracite`.
        public static let brandAnthracite = Color(hex: 0x2F3033)

        /// Logo blue (blue-600). Surfaces with white text (5.1:1), large type, icons. Never small text on
        /// light backgrounds.
        ///
        /// Token `color.brand.blue`.
        public static let brandBlue = Color(hex: 0x1D71B8)

        /// Logo gray (K 85). Only inside the logo.
        ///
        /// Token `color.brand.gray`.
        public static let brandGray = Color(hex: 0x4A4A49)

        /// Logo gray on dark backgrounds; text in dark mode.
        ///
        /// Token `color.brand.gray-light`.
        public static let brandGrayLight = Color(hex: 0xE3E3E3)

        /// Logo yellow. Small accents only (at most 10 % of an area): dots, highlight behind dark text, focus
        /// halo, details on dark surfaces. Never text or meaning on light backgrounds.
        ///
        /// Token `color.brand.yellow`.
        public static let brandYellow = Color(hex: 0xFCEA10)

        /// Token `color.chart.1`.
        public static let chart1 = Colors.brandBlue

        /// Token `color.chart.2`.
        public static let chart2 = Color(hex: 0xE69F00)

        /// Token `color.chart.3`.
        public static let chart3 = Color(hex: 0x56B4E9)

        /// Token `color.chart.4`.
        public static let chart4 = Color(hex: 0x009E73)

        /// Token `color.chart.5`.
        public static let chart5 = Color(hex: 0xD55E00)

        /// Token `color.chart.6`.
        public static let chart6 = Color(hex: 0xCC79A7)

        /// Token `color.chart.7`.
        public static let chart7 = Colors.brandAnthracite

        /// Attributes, properties and parameters in code samples in dark mode with more contrast (9.1:1 on
        /// Neutral 900).
        ///
        /// Token `color.code-brown.200`.
        public static let codeBrown200 = Color(hex: 0xEFC89A)

        /// Attributes, properties and parameters in code samples in dark mode (7.6:1 on Neutral 900).
        ///
        /// Token `color.code-brown.300`.
        public static let codeBrown300 = Color(hex: 0xDEB78A)

        /// Attributes, properties and parameters in code samples on light backgrounds (7.1:1 on Neutral 50).
        ///
        /// Token `color.code-brown.700`.
        public static let codeBrown700 = Color(hex: 0x79460F)

        /// Attributes, properties and parameters in code samples on light backgrounds with more contrast
        /// (9.9:1 on Neutral 50).
        ///
        /// Token `color.code-brown.800`.
        public static let codeBrown800 = Color(hex: 0x5B340A)

        /// Texts and numbers in code samples in dark mode with more contrast (9.1:1 on Neutral 900).
        ///
        /// Token `color.code-moss.200`.
        public static let codeMoss200 = Color(hex: 0xA7DBB1)

        /// Texts and numbers in code samples in dark mode (7.6:1 on Neutral 900).
        ///
        /// Token `color.code-moss.300`.
        public static let codeMoss300 = Color(hex: 0x96CAA0)

        /// Texts and numbers in code samples on light backgrounds (7.1:1 on Neutral 50).
        ///
        /// Token `color.code-moss.700`.
        public static let codeMoss700 = Color(hex: 0x1C5E30)

        /// Texts and numbers in code samples on light backgrounds with more contrast (10.0:1 on Neutral 50).
        ///
        /// Token `color.code-moss.800`.
        public static let codeMoss800 = Color(hex: 0x144623)

        /// Elements, types and functions in code samples in dark mode with more contrast (9.1:1 on Neutral
        /// 900).
        ///
        /// Token `color.code-raspberry.200`.
        public static let codeRaspberry200 = Color(hex: 0xFFBDD0)

        /// Elements, types and functions in code samples in dark mode (7.7:1 on Neutral 900).
        ///
        /// Token `color.code-raspberry.300`.
        public static let codeRaspberry300 = Color(hex: 0xF6A9C0)

        /// Elements, types and functions in code samples on light backgrounds (7.1:1 on Neutral 50).
        ///
        /// Token `color.code-raspberry.700`.
        public static let codeRaspberry700 = Color(hex: 0x922C54)

        /// Elements, types and functions in code samples on light backgrounds with more contrast (9.9:1 on
        /// Neutral 50).
        ///
        /// Token `color.code-raspberry.800`.
        public static let codeRaspberry800 = Color(hex: 0x6E203E)

        /// Keywords in code samples in dark mode with more contrast (9.1:1 on Neutral 900).
        ///
        /// Token `color.code-violet.200`.
        public static let codeViolet200 = Color(hex: 0xD9C6FF)

        /// Keywords in code samples in dark mode (7.6:1 on Neutral 900).
        ///
        /// Token `color.code-violet.300`.
        public static let codeViolet300 = Color(hex: 0xCBB2FB)

        /// Keywords in code samples on light backgrounds (7.1:1 on Neutral 50).
        ///
        /// Token `color.code-violet.700`.
        public static let codeViolet700 = Color(hex: 0x653D9D)

        /// Keywords in code samples on light backgrounds with more contrast (9.9:1 on Neutral 50).
        ///
        /// Token `color.code-violet.800`.
        public static let codeViolet800 = Color(hex: 0x4C2D77)

        /// Token `color.green.100`.
        public static let green100 = Color(hex: 0xE2FAEE)

        /// Token `color.green.300`.
        public static let green300 = Color(hex: 0x79DBB2)

        /// Token `color.green.600`.
        public static let green600 = Color(hex: 0x038660)

        /// Token `color.green.700`.
        public static let green700 = Color(hex: 0x02684A)

        /// Token `color.neutral.0`.
        public static let neutral0 = Color(hex: 0xFFFFFF)

        /// Token `color.neutral.50`.
        public static let neutral50 = Color(hex: 0xF4F5F7)

        /// Token `color.neutral.100`.
        public static let neutral100 = Color(hex: 0xEAEBED)

        /// Token `color.neutral.200`.
        public static let neutral200 = Color(hex: 0xD7D9DC)

        /// Token `color.neutral.300`.
        public static let neutral300 = Color(hex: 0xBCBEC1)

        /// Token `color.neutral.400`.
        public static let neutral400 = Color(hex: 0x9D9EA2)

        /// Token `color.neutral.500`.
        public static let neutral500 = Color(hex: 0x818387)

        /// Token `color.neutral.600`.
        public static let neutral600 = Color(hex: 0x6C6E71)

        /// Token `color.neutral.700`.
        public static let neutral700 = Color(hex: 0x515356)

        /// Token `color.neutral.800`.
        public static let neutral800 = Color(hex: 0x3C3D41)

        /// Token `color.neutral.850`.
        public static let neutral850 = Colors.brandAnthracite

        /// Token `color.neutral.900`.
        public static let neutral900 = Color(hex: 0x292B2E)

        /// Background in dark mode; never pure black.
        ///
        /// Token `color.neutral.950`.
        public static let neutral950 = Color(hex: 0x18191B)

        /// Warnings: 12 % of Bernstein 300.
        ///
        /// Token `color.neutral-tinted.amber`.
        public static let neutralTintedAmber = Color(hex: 0x2F2B25)

        /// Information: 12 % of Blau 300.
        ///
        /// Token `color.neutral-tinted.blue`.
        public static let neutralTintedBlue = Color(hex: 0x242A30)

        /// Success: 12 % of Grün 300.
        ///
        /// Token `color.neutral-tinted.green`.
        public static let neutralTintedGreen = Color(hex: 0x232D2B)

        /// Errors: 12 % of Rot 300.
        ///
        /// Token `color.neutral-tinted.red`.
        public static let neutralTintedRed = Color(hex: 0x2F2829)

        /// Important messages of the association: 12 % of the yellow of the logo.
        ///
        /// Token `color.neutral-tinted.yellow`.
        public static let neutralTintedYellow = Color(hex: 0x2E2E23)

        /// Token `color.neutral-tinted-darker.amber`.
        public static let neutralTintedDarkerAmber = Color(hex: 0x2B2823)

        /// Token `color.neutral-tinted-darker.blue`.
        public static let neutralTintedDarkerBlue = Color(hex: 0x22272D)

        /// Token `color.neutral-tinted-darker.green`.
        public static let neutralTintedDarkerGreen = Color(hex: 0x222928)

        /// Token `color.neutral-tinted-darker.red`.
        public static let neutralTintedDarkerRed = Color(hex: 0x2B2526)

        /// Token `color.neutral-tinted-darker.yellow`.
        public static let neutralTintedDarkerYellow = Color(hex: 0x2A2B22)

        /// Token `color.red.100`.
        public static let red100 = Color(hex: 0xFFEDEB)

        /// Token `color.red.300`.
        public static let red300 = Color(hex: 0xF8A49D)

        /// Token `color.red.600`.
        public static let red600 = Color(hex: 0xCC2827)

        /// Token `color.red.700`.
        public static let red700 = Color(hex: 0xA51E24)

        /// Errors on light backgrounds with more contrast (10.8:1 on white).
        ///
        /// Token `color.red.800`.
        public static let red800 = Color(hex: 0x7B1217)

        /// Marker behind white text on the emphasis band (7.0:1).
        ///
        /// Token `color.yellow.700`.
        public static let yellow700 = Color(hex: 0x6E5600)

        /// Marker behind light text in dark mode (7.1:1 with light gray).
        ///
        /// Token `color.yellow.800`.
        public static let yellow800 = Color(hex: 0x5A4600)
    }
}
