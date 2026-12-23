import Foundation
import Testing

@testable import DesignSystem

/// Tokens and symbols become Swift with a doc comment on everything.
struct GeneratedSourceTests {
    /// A family with one group.
    private static let sizes = TokenFamily(
        name: "Sizes",
        purpose: "Lengths.",
        type: "CGFloat",
        groups: [.named("space")]
    )

    /// A token of the family, one for websites, and one of another family.
    private static let tokens = [
        DesignToken(path: ["space", "4"], value: .dimension(1, unit: "rem"), purpose: "Between buttons."),
        DesignToken(path: ["space", "web"], value: .number(1), isForWebsitesOnly: true),
        DesignToken(path: ["color", "blue"], value: .color("000000")),
    ]

    /// A family holds the tokens of its groups and leaves out what apps do not need.
    @Test func writesFamilies() {
        #expect(
            Self.sizes.source(from: Self.tokens) == """
                import SwiftUI

                /// Written by `Scripts/import-design-system.sh` from the tokens of the design system.
                extension DbfTokens {
                    /// Lengths.
                    public enum Sizes {
                        /// Between buttons.
                        ///
                        /// Token `space.4`.
                        public static let space4: CGFloat = 16
                    }
                }

                """
        )
    }

    /// A role knows its color in both modes, with and without more contrast.
    @Test func writesRoles() {
        let source = ColorRoleFile(tokens: [
            DesignToken(path: ["color", "role", "link-hover"], value: .reference(["color", "blue", "800"]))
        ]).source
        #expect(source.contains("    /// Token `color.role.link-hover`.\n    case linkHover\n"))
        for family in ["LightRoles", "DarkRoles", "LightRolesMoreContrast", "DarkRolesMoreContrast"] {
            #expect(source.contains("case .linkHover: DbfTokens.\(family).linkHover\n"), "\(family)")
        }
    }

    /// With more contrast, a role that the design system does not name keeps its color.
    @Test func changesOnlyWhatTheDesignSystemNames() {
        let blue = DesignToken(path: ["color", "role", "link"], value: .reference(["color", "blue", "700"]))
        let gray = DesignToken(path: ["color", "role", "text"], value: .reference(["color", "gray", "800"]))
        let navy = DesignToken(path: ["color", "role", "link"], value: .reference(["color", "blue", "800"]))
        #expect([blue, gray].changed(by: [navy]) == [navy, gray])
    }

    /// A symbol keeps the name of its drawing, and people read what it is called.
    @Test func writesSymbols() {
        let textSize = Symbol(name: "text-size", germanName: "Schriftgröße", svg: "")
        #expect(textSize.declaration == "    /// „Schriftgröße“\n    case textSize = \"text-size\"\n")
        let mail = Symbol(name: "mail", germanName: "E-Mail", svg: "")
        #expect(mail.declaration == "    /// „E-Mail“\n    case mail\n")
    }

    /// A drawing takes the color of the text beside it and stays sharp at every size.
    @Test func writesDrawings() {
        var catalog = AssetCatalog()
        catalog.add("mail", svg: #"<svg stroke="currentColor"/>"#)
        #expect(catalog.files["mail.imageset/mail.svg"] == "<svg stroke=\"#000\"/>\n")
        let settings = catalog.files["mail.imageset/Contents.json"]
        #expect(settings?.contains(#""template-rendering-intent" : "template""#) == true)
        #expect(settings?.contains(#""preserves-vector-representation" : true"#) == true)
        #expect(catalog.files["Contents.json"] != nil)
    }
}
