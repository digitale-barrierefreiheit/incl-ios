import SwiftUI

/// A page with its examples.
struct PageView: View {
    /// The page.
    let page: Page

    /// The view that has the examples.
    var body: some View {
        switch page {
        case .button: ButtonPage()
        case .toggleButton: ToggleButtonPage()
        case .segmentedButton: SegmentedButtonPage()
        case .toolbar: ToolbarPage()
        case .settings: SwitchPage()
        case .checkbox: CheckboxPage()
        case .radioButton: RadioButtonPage()
        case .dropdown: DropdownPage()
        case .selectionList: SelectionListPage()
        case .textField: TextFieldPage()
        case .textArea: TextAreaPage()
        case .notice: NoticePage()
        case .errorSummary: ErrorSummaryPage()
        case .progress: ProgressPage()
        case .carousel: CarouselPage()
        case .dialog: DialogPage()
        case .popover: PopoverPage()
        case .callout: CalloutPage()
        case .link: LinkPage()
        case .card: CardPage()
        case .badge: BadgePage()
        case .disclosure: DisclosurePage()
        case .accordion: AccordionPage()
        case .navigation: NavigationPage()
        case .section: SectionPage()
        case .split: SplitPage()
        case .form: FormPage()
        case .heading: HeadingPage()
        case .color: ColorPage()
        case .typography: TypographyPage()
        case .symbol: SymbolPage()
        }
    }
}
