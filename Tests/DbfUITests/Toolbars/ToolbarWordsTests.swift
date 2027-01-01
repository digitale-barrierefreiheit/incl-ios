import Testing

@testable import DbfUI

/// A toolbar decides for all of its buttons what they show.
struct ToolbarWordsTests {
    /// What stands on the button that makes letters bold.
    private let bold = ChoiceWords(title: "Fett", icon: .bold)

    /// What stands on the button that deletes something.
    private let delete = ChoiceWords(title: "Löschen", icon: .delete)

    /// Words and symbols stand together as long as the app wants nothing else.
    @Test func showsSymbolsWithWords() {
        let words = DbfToolbarLabels.both.words(of: bold)
        #expect(words.icon == .bold)
        #expect(!words.isLabelHidden)
    }

    /// Words can stand alone.
    @Test func leavesSymbolsOut() {
        #expect(DbfToolbarLabels.words.words(of: bold).icon == nil)
    }

    /// Only symbols that many people know from programs for texts may stand without a word.
    @Test func hidesOnlyWordsOfKnownSymbols() {
        #expect(DbfToolbarLabels.symbols.words(of: bold).isSymbolAlone)
        #expect(!DbfToolbarLabels.symbols.words(of: delete).isSymbolAlone)
        #expect(!DbfToolbarLabels.symbols.words(of: ChoiceWords(title: "Antworten")).isSymbolAlone)
        let known: [DbfIcon] = [
            .undo, .redo, .heading, .subheading, .bold, .link, .list, .listNumbered, .search, .print,
        ]
        #expect(DbfIcon.allCases.filter(\.isKnownFromTexts) == DbfIcon.allCases.filter(known.contains))
    }

    /// What only starts an action never has a check mark, not even with more contrast.
    @Test func marksOnlyWhatStaysOn() {
        #expect(!ChoiceWords(title: "Antworten", canBeOn: false).hasCheckMark(withMoreContrast: true))
        #expect(ChoiceWords(title: "Fett").hasCheckMark(withMoreContrast: false))
    }

    /// A button that the app wants to show as a symbol stays one, unless the toolbar shows words alone.
    @Test func keepsWhatTheAppHides() {
        let captions = ChoiceWords(title: "Untertitel", icon: .captions, isLabelHidden: true)
        #expect(DbfToolbarLabels.both.words(of: captions).isSymbolAlone)
        #expect(DbfToolbarLabels.symbols.words(of: captions).isSymbolAlone)
        #expect(!DbfToolbarLabels.words.words(of: captions).isSymbolAlone)
    }
}
