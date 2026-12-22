import DbfDesign
import SwiftUI

/// A surface in light or in dark mode, on which people see a control.
struct Ground {
    /// Every surface in both modes.
    static let all = DbfSurface.allCases.flatMap { surface in
        ColorScheme.allCases.map { Ground(surface: surface, colorScheme: $0) }
    }

    /// The surface.
    let surface: DbfSurface

    /// Light or dark mode.
    let colorScheme: ColorScheme

    /// Finds the color that people see.
    ///
    /// - Parameter role: The purpose of the color.
    /// - Returns: The color.
    func color(of role: DbfColorRole) -> Color {
        role.color(on: surface, in: colorScheme)
    }
}
