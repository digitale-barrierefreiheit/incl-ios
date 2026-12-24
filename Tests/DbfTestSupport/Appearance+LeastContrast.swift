import DbfDesign

/// The contrasts that the design system asks for, which are higher for people who have asked for more.
extension Appearance {
    /// The least contrast of running text: more than WCAG asks for on level AA.
    package var leastContrastOfRunningText: Double { hasMoreContrast ? 13 : 7 }

    /// The least contrast of all other words.
    package var leastContrastOfWords: Double { hasMoreContrast ? 9 : 7 }

    /// The least contrast of whatever people have to see, such as the frame of a control or a symbol.
    package var leastContrastOfShapes: Double { hasMoreContrast ? 4.5 : 3 }
}
