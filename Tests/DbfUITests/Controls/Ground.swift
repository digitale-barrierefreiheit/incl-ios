import DbfDesign
import SwiftUI

/// A surface on which people see a control, in light or dark mode and with or without more contrast.
struct Ground {
    /// Every surface in all appearances.
    static let all = DbfSurface.allCases.flatMap { surface in
        Appearance.allCases.map { Ground(surface: surface, appearance: $0) }
    }

    /// The surface.
    let surface: DbfSurface

    /// How people look at the colors.
    let appearance: Appearance

    /// Finds the color that people see.
    ///
    /// - Parameter role: The purpose of the color.
    /// - Returns: The color.
    func color(of role: DbfColorRole) -> Color {
        role.color(on: surface, in: appearance)
    }
}
