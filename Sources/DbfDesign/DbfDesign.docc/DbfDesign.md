# ``DbfDesign``

The colors, texts and symbols of Digitale Barrierefreiheit e.V. for iOS apps.

## Overview

The components of `DbfUI` are made of these parts, and an app uses them for everything that it draws by itself.

- **Colors** have roles. `.foregroundStyle(.dbf(.textMuted))` takes the right gray for light and dark mode, for the
  surface on which the text stands, and for people who have asked for more contrast.
- **Surfaces** set the colors of everything on them. `.dbfSurface(.calm)` puts a view on a pale ground.
- **Texts** have styles. `.dbfTextStyle(.heading1)` sets the heading of a page in Inter, and it grows with the text
  size of the device.
- **Symbols** stand beside words. `DbfSymbol(.captions)` takes the color of the words and grows with them.
- **Sheets and popovers** start afresh. With `.dbfPresentation()`, they have a solid ground and the colors of a page,
  whatever surface they open from.
- **Settings** of an app add to those of the device. `.dbfMoreContrast(_:)` and `.dbfLargerText(by:)` stand on its root
  view, and sheets and menus follow them, too.

The [manual of the design system](https://design.digitale-barrierefreiheit.org/) says in German when to use what.

## Topics

### Colors

- ``DbfColorRole``
- ``DbfSurface``

### Texts and symbols

- ``DbfTextStyle``
- ``DbfIcon``
- ``DbfSymbol``

### Tokens

- ``DbfTokens``
