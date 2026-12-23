import SwiftUI
import Testing

@testable import DbfUI

/// What a container decides reaches the parts that an app puts into it.
@MainActor
struct ContainerTests {
    /// A list tells its cards whether they are joined.
    @Test func tellsCardsAboutTheirList() {
        let memory = Witness<CardSetting>.Memory()
        _ = Measured(DbfCardList(isJoined: true) { Witness(of: \.cardSetting, memory: memory) })
        #expect(memory.value?.isJoined == true)
    }

    /// An accordion tells its sections where they stand.
    @Test func tellsSectionsAboutTheirAccordion() {
        let memory = Witness<DisclosurePlace>.Memory()
        _ = Measured(DbfAccordion { Witness(of: \.disclosurePlace, memory: memory) })
        #expect(memory.value == .accordion)
    }

    /// What a section opens does not belong to the accordion itself.
    ///
    /// Otherwise a disclosure in it would close the section around it as soon as somebody opens it.
    @Test func setsContentsApartFromSections() {
        let place = Witness<DisclosurePlace>.Memory()
        let openSection = Witness<Binding<OpenSection>?>.Memory()
        let accordion = DbfAccordion {
            DbfDisclosure("Untertitel", isExpanded: .constant(true)) {
                Witness(of: \.disclosurePlace, memory: place)
                Witness(of: \.openSection, memory: openSection)
            }
        }
        _ = Measured(accordion)
        #expect(place.value == .text)
        #expect(openSection.value.map { $0 == nil } == true)
    }

    /// Texts in a card or a notice know the surface below them, whatever is around.
    ///
    /// - Parameter surroundings: The surface on which the card and the notice stand.
    @Test(arguments: DbfSurface.allCases)
    func tellsTextsAboutTheirSurface(surroundings: DbfSurface) {
        let memory = Witness<DbfSurface>.Memory()
        let witness = Witness(of: \.dbfSurface, memory: memory)
        _ = Measured(DbfCard("Karte") { witness }.dbfSurface(surroundings))
        #expect(memory.value == .page)
        _ = Measured(DbfCard("Karte", isEmphasized: true) { witness }.dbfSurface(surroundings))
        #expect(memory.value == .emphasis)
        _ = Measured(DbfNotice(.info) { witness }.dbfSurface(surroundings))
        #expect(memory.value == .calm)
    }

    /// A form knows its groups, although an app names them for the scroll position.
    @Test func setsGroupsApartFromFields() {
        let field = DbfTextField("Name", text: .constant(""))
        let group = DbfRadioGroup("Tag", selection: .constant(nil), options: [.init(1, "Montag")]).id("day")
        let parts = Measured(field).size.height + Measured(group).size.height
        let form = DbfForm {
            field
            group
        }
        #expect(abs(Measured(form).size.height - parts - DbfTokens.Sizes.space12) < 1)
    }
}
