# ``DbfUI``

The components and layouts of Digitale Barrierefreiheit e.V. for iOS apps that everybody can use.

## Overview

The components build on the controls of SwiftUI. They bring the colors, the typeface and the shapes of the design system,
and what people with disabilities need: names for VoiceOver and Voice Control, targets of at least 44 × 44 points, texts
that grow with the text size of the device, and clear colors in light and dark mode, even stronger ones for people who
have asked for more contrast.

```swift
import DbfUI
import SwiftUI

struct RegistrationView: View {
    @State private var name = ""

    var body: some View {
        ScrollView {
            DbfSection {
                DbfHeading("Anmeldung", level: .h1)
                DbfForm {
                    DbfTextField("Name", text: $name)
                    DbfButton("Anmeldung absenden") {}
                }
            }
        }
        .dbfSurface(.page)
    }
}
```

`import DbfUI` also brings the colors, texts and symbols of `DbfDesign`.

The [manual of the design system](https://design.digitale-barrierefreiheit.org/komponenten/) says in German when to use
which component, and how to write its words.

## Topics

### Actions

- ``DbfButton``
- ``DbfIconButton``
- ``DbfButtonVariant``
- ``DbfButtonDirection``
- ``DbfButtonStyle``
- ``DbfIconButtonSymbol``

### Toolbars

- ``DbfToolbar``
- ``DbfToolbarGroup``
- ``DbfToolbarButton``
- ``DbfToolbarLook``
- ``DbfToolbarLabels``

### Choices

- ``DbfCheckbox``
- ``DbfCheckboxGroup``
- ``DbfCheckboxGroupStyle``
- ``DbfRadioGroup``
- ``DbfRadioGroupStyle``
- ``DbfSegmentedButton``
- ``DbfSwitch``
- ``DbfToggleButton``

### Fields

- ``DbfTextField``
- ``DbfTextArea``
- ``DbfDropdown``
- ``DbfSelectionList``

### Notices

- ``DbfNotice``
- ``DbfNoticeType``
- ``DbfNoticeAnnouncement``
- ``DbfErrorSummary``
- ``DbfFormErrors``

### Progress

- ``DbfLoading``
- ``DbfProgress``
- ``DbfGoal``

### Badges

- ``DbfBadge``
- ``DbfBadgeType``
- ``DbfBadgeCount``

### Tips

- ``DbfTipViewStyle``

### Links

- ``DbfLink``
- ``DbfText``
- ``DbfFile``

### Cards

- ``DbfCardList``
- ``DbfCard``

### Carousels

- ``DbfCarousel``
- ``DbfCarouselItem``

### Disclosures

- ``DbfDisclosure``
- ``DbfAccordion``

### Navigation

- ``DbfNavigation``
- ``DbfDestination``

### Layouts

- ``DbfSection``
- ``DbfBand``
- ``DbfSplit``
- ``DbfForm``
- ``DbfFormSection``
- ``DbfActions``
- ``DbfHeading``
- ``DbfKicker``
