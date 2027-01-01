import SwiftUI

/// The ground on which content stands.
///
/// It decides which colors the content needs to be easy to read.
public enum DbfSurface: CaseIterable, Sendable {
    /// The plain ground of a page.
    case page

    /// A pale ground that sets a part of a page apart, such as a calm band or a notice.
    case calm

    /// A dark blue ground for what matters most on a page, such as an emphasis card.
    case emphasis
}

/// What a view knows about the ground below it.
extension EnvironmentValues {
    /// The ground on which a view stands.
    ///
    /// A popover or a sheet has a ground of its own, wherever it opens from.
    public var dbfSurface: DbfSurface {
        get { self[SurfaceKey.self] }
        set { self[SurfaceKey.self] = newValue }
    }
}

/// Names the ground for whatever stands on it.
private struct SurfaceKey: PageBoundKey {
    /// Everything stands on the ground of a page at first.
    static let defaultValue = DbfSurface.page
}

/// Grounds for views.
extension View {
    /// Puts a view on a surface, whose colors everything in the view takes.
    ///
    /// - Parameter surface: The surface.
    /// - Returns: The view with the surface behind it.
    public func dbfSurface(_ surface: DbfSurface) -> some View {
        background(.dbf(.background)).takingColors(of: surface)
    }

    /// Sets the colors that everything in a view takes, but paints no ground.
    ///
    /// This is for components that paint their own one.
    ///
    /// - Parameter surface: The surface to which the ground of the component is most alike.
    /// - Returns: The view with colors that are easy to read there.
    package func takingColors(of surface: DbfSurface) -> some View {
        modifier(SurfaceColors(surface: surface))
    }
}

/// Sets the colors of what stands on a surface.
private struct SurfaceColors: ViewModifier {
    /// The ground.
    let surface: DbfSurface

    /// How people look at the colors.
    @Environment(\.appearance) private var appearance

    /// Sets the colors of texts and of the controls of the system.
    ///
    /// - Parameter content: The view.
    /// - Returns: The view, which knows its ground.
    func body(content: Content) -> some View {
        content
            .foregroundStyle(.dbf(.text))
            .tint(DbfColorRole.link.color(on: surface, in: appearance))
            .environment(\.dbfSurface, surface)
    }
}
