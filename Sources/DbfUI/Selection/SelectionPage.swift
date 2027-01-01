import SwiftUI

/// The page on which people search and choose.
///
/// Every choice counts at once and moves nothing. The page stays until people go back.
struct SelectionPage<Value: Hashable>: View {
    /// What stands above the options.
    private enum Beginning {
        /// The question, as long as nobody searches.
        case question

        /// How many options there are.
        case count
    }

    /// Where the search stands.
    ///
    /// People see it at once. Before iOS 26, the system would hide it until they pull the list down.
    private static var searchPlace: SearchFieldPlacement {
        if #available(iOS 26, *) { .automatic } else { .navigationBarDrawer(displayMode: .always) }
    }

    /// What the list asks.
    let question: Question

    /// All options.
    let options: [DbfSelectionList<Value>.Option]

    /// What people have chosen.
    @Binding var selection: Set<Value>

    /// Whether people can choose only one option.
    let isSingle: Bool

    /// What the search is called.
    let searchLabel: LocalizedStringKey

    /// Counts the options.
    let count: OptionCount

    /// What people have written into the search.
    @State private var searchedWords = ""

    /// The words for which VoiceOver has said how many options fit.
    ///
    /// It does not say it again when people come back to the page.
    @State private var answeredWords = ""

    /// The options with the search of the system.
    ///
    /// The question stands above them and not in the bar, where the system would cut it off. VoiceOver still
    /// knows it as the title of the page.
    var body: some View {
        ScrollViewReader { list(for: search, on: $0) }
            .listStyle(.plain)
            .environment(\.defaultMinListRowHeight, 0)
            .scrollContentBackground(.hidden)
            .dbfSurface(.page)
            .searchable(text: $searchedWords, placement: Self.searchPlace, prompt: searchLabel)
            .background { SearchPromptColor(words: searchedWords) }
            .autocorrectionDisabled()
            .navigationTitle(question.label)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar(removing: .title)
            .task(id: searchedWords, sayWhatIsFound)
    }

    /// Puts the rows of the page into a list.
    ///
    /// Every other search begins at the top again. The list itself would stay where people have scrolled
    /// before, and only show the last options that fit.
    ///
    /// - Parameters:
    ///   - search: The search in the options.
    ///   - page: What scrolls the list.
    /// - Returns: The list.
    private func list(for search: OptionSearch<Value>, on page: ScrollViewProxy) -> some View {
        List {
            rows(for: search)
                .modifier(PageWidth())
                .listRowInsets(EdgeInsets())
                .listRowSeparator(.hidden)
                .listRowBackground(Color.clear)
        }
        .onChange(of: searchedWords) {
            page.scrollTo(search.isRunning ? Beginning.count : .question, anchor: .top)
        }
    }

    /// The search in the options.
    private var search: OptionSearch<Value> {
        OptionSearch(options: options, words: searchedWords)
    }

    /// Puts the parts of the page below each other.
    ///
    /// During a search, the question leaves its room to what fits.
    ///
    /// - Parameter search: The search in the options.
    /// - Returns: The rows of the list.
    @ViewBuilder
    private func rows(for search: OptionSearch<Value>) -> some View {
        if !search.isRunning { PageQuestion(question: question).id(Beginning.question) }
        let chosen = isSingle ? nil : search.chosenCount(in: selection)
        OptionCountText(count: count, search: search, chosen: chosen).id(Beginning.count)
        ForEach(search.found, id: \.value) { option in
            OptionRow(option: option, isChosen: selection.contains(option.value)) {
                selection.choose(option.value, isSingle: isSingle)
            }
        }
        if !search.found.isEmpty { Separator().modifier(LineWidth(DbfTokens.Measures.setting)) }
        let namesBesides = search.chosenBesides(selection).map(\.name)
        if !namesBesides.isEmpty { ChosenBesides(names: namesBesides) }
    }

    /// Lets VoiceOver say how many options people have found, as soon as they have stopped writing.
    private func sayWhatIsFound() async {
        guard searchedWords != answeredWords else { return }
        guard (try? await Task.sleep(for: VoiceOver.pauseAfterWriting)) != nil else { return }
        answeredWords = searchedWords
        let answer = search
        guard answer.isRunning else { return }
        Announcement(count.words(found: answer.found.count), priority: .low).post()
    }
}
