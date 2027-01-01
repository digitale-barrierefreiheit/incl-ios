import SwiftUI

/// Written by `Scripts/import-design-system.sh` from the tokens of the design system.
extension DbfTokens {
    /// Lengths in points at the default text size.
    public enum Sizes {
        /// The rounded end of buttons and calls to action, half their minimum height (3 rem): on one line a
        /// half circle like the end of a stripe, on several lines rounded corners that leave the words whole.
        /// Buttons round the end they point to: the trailing end by default, the leading end for backward
        /// actions, both ends for actions without a direction.
        ///
        /// Token `radius.button-end`.
        public static let radiusButtonEnd: CGFloat = 24

        /// Text fields, text areas, dropdowns and checkboxes: crisp, like most surfaces.
        ///
        /// Token `radius.control`.
        public static let radiusControl: CGFloat = 0

        /// Circles like the dots beside the stripes of the logo: radio buttons and their dot, the knob of a
        /// switch, the dot around the number of a Badge.
        ///
        /// Token `radius.dot`.
        public static let radiusDot: CGFloat = 999

        /// Token `radius.none`.
        public static let radiusNone: CGFloat = 0

        /// The rounded end of the logo's stripes: a half circle at any height. The stripes of the kicker and
        /// of key figures round their leading end; the track of a switch, which points in no direction,
        /// rounds both ends.
        ///
        /// Token `radius.stripe`.
        public static let radiusStripe: CGFloat = 999

        /// Token `border.accent`.
        public static let borderAccent: CGFloat = 4

        /// Borders of inputs, switches and secondary buttons (≥ 3:1 contrast), and of an emphasized Badge.
        ///
        /// Token `border.control`.
        public static let borderControl: CGFloat = 2

        /// Token `border.hairline`.
        public static let borderHairline: CGFloat = 1

        /// Depth of the shadow at rest: 4 px at the default text size.
        ///
        /// Token `shadow.offset`.
        public static let shadowOffset: CGFloat = 4

        /// Depth of a card with a link under a pointer, while pressed and with the focus: twice as deep,
        /// while the card itself stays where it is.
        ///
        /// Token `shadow.offset-hover`.
        public static let shadowOffsetHover: CGFloat = 8

        /// Token `focus.halo`.
        public static let focusHalo: CGFloat = 6

        /// Token `focus.outline`.
        public static let focusOutline: CGFloat = 3

        /// Token `space.1`.
        public static let space1: CGFloat = 4

        /// Token `space.2`.
        public static let space2: CGFloat = 8

        /// Token `space.3`.
        public static let space3: CGFloat = 12

        /// Token `space.4`.
        public static let space4: CGFloat = 16

        /// Token `space.6`.
        public static let space6: CGFloat = 24

        /// Token `space.8`.
        public static let space8: CGFloat = 32

        /// Token `space.12`.
        public static let space12: CGFloat = 48

        /// Token `space.16`.
        public static let space16: CGFloat = 64

        /// Token `space.24`.
        public static let space24: CGFloat = 96

        /// Token `space.32`.
        public static let space32: CGFloat = 128

        /// Inside cards from a list width of 38 rem; below, a card takes card-narrow, below 20 rem space.4
        /// and below 12 rem space.2, in the apps below 10 rem (packages/css/components/card.css).
        ///
        /// Token `layout.card`.
        public static let layoutCard: CGFloat = 32

        /// Token `layout.card-narrow`.
        public static let layoutCardNarrow: CGFloat = 24

        /// Side margins of the content; 1.25 rem on narrow screens.
        ///
        /// Token `layout.gutter`.
        public static let layoutGutter: CGFloat = 36

        /// Token `layout.gutter-narrow`.
        public static let layoutGutterNarrow: CGFloat = 20

        /// Maximum width of the page content (1280 px).
        ///
        /// Token `layout.page-max`.
        public static let layoutPageMax: CGFloat = 1280

        /// Maximum width of documentation pages with navigation on both sides (1440 px).
        ///
        /// Token `layout.page-max-wide`.
        public static let layoutPageMaxWide: CGFloat = 1440

        /// Between sections; 3.5 rem on narrow screens.
        ///
        /// Token `layout.section`.
        public static let layoutSection: CGFloat = 96

        /// Token `layout.section-narrow`.
        public static let layoutSectionNarrow: CGFloat = 56

        /// How far the foot of the speech bubble around a callout reaches below its lower edge.
        ///
        /// Token `layout.speech-foot`.
        public static let layoutSpeechFoot: CGFloat = 22

        /// From it, a list of four cards sets them in a row.
        ///
        /// Token `container.cards-four`.
        public static let containerCardsFour: CGFloat = 1152

        /// From it, a list of three, five or six cards sets them in threes.
        ///
        /// Token `container.cards-three`.
        public static let containerCardsThree: CGFloat = 928

        /// From it, a list of two, four or six cards sets them in pairs, and cards take layout.card inside.
        ///
        /// Token `container.cards-two`.
        public static let containerCardsTwo: CGFloat = 608

        /// From it, the arrows of a Carousel lie on its pictures or stand beside its Cards; below, they stand
        /// at the ends of the row of dots. Two arrows with their room take 7.5 rem, a quarter of this width.
        ///
        /// Token `container.carousel-arrows`.
        public static let containerCarouselArrows: CGFloat = 480

        /// Below it – a phone of 320 px, or one of 640 px at 200 % text – a card moves its words 1 rem from
        /// its edges (space.4). The width of a narrow window, too (`max-narrow:`): below it, words wider than
        /// their line break in every layout, and short code and the details of a file may wrap.
        ///
        /// Token `container.narrow`.
        public static let containerNarrow: CGFloat = 320

        /// Below it, which happens only with enlarged text, toggle buttons and segments as wide as their line
        /// keep 0.25 rem at their end. In the apps cards move their words 8 dp or pt from their edges there
        /// (space.2); on websites they do so below container.tight.
        ///
        /// Token `container.narrowest`.
        public static let containerNarrowest: CGFloat = 160

        /// The box of a checkbox and the circle of a radio button, 24 CSS px, and the height of a switch,
        /// which is twice as wide. Their marks take their proportions from it, and so does every other check
        /// mark: on a toggle button or a segment that is on, in the open list of a dropdown and on a switch
        /// whose page chooses it.
        ///
        /// Token `control.choice`.
        public static let controlChoice: CGFloat = 24

        /// Token `target.android`.
        public static let targetAndroid: CGFloat = 48

        /// Token `target.ios`.
        public static let targetIos: CGFloat = 44

        /// 44 CSS px.
        ///
        /// Token `target.web`.
        public static let targetWeb: CGFloat = 44

        /// Running text (18 px).
        ///
        /// Token `text.size.body`.
        public static let textSizeBody: CGFloat = 18

        /// Fluid from 2.75 rem to 5.5 rem. Campaign headlines, at least 3 × body size.
        ///
        /// Token `text.size.display`.
        public static let textSizeDisplay: CGFloat = 88

        /// Running text of pages in Leichte Sprache: above the 1.2 em of BITV 2.0 (19.2 px).
        ///
        /// Token `text.size.easy-language`.
        public static let textSizeEasyLanguage: CGFloat = 20

        /// Key figures; fluid from text.size-min.figure.
        ///
        /// Token `text.size.figure`.
        public static let textSizeFigure: CGFloat = 72

        /// Legal footnotes only, 15 px: an x-height of at least 8 px as EN 301 549 recommends. Never for
        /// interactive labels.
        ///
        /// Token `text.size.fine`.
        public static let textSizeFine: CGFloat = 15

        /// Fluid from 2.375 rem to 4 rem.
        ///
        /// Token `text.size.h1`.
        public static let textSizeH1: CGFloat = 64

        /// Fluid from 1.875 rem (narrow) to 2.75 rem (wide).
        ///
        /// Token `text.size.h2`.
        public static let textSizeH2: CGFloat = 44

        /// Token `text.size.h3`.
        public static let textSizeH3: CGFloat = 28

        /// Lead paragraphs, h4.
        ///
        /// Token `text.size.lead`.
        public static let textSizeLead: CGFloat = 22

        /// Pull quotes (.quotation).
        ///
        /// Token `text.size.quotation`.
        public static let textSizeQuotation: CGFloat = 36

        /// Meta information, captions, labels.
        ///
        /// Token `text.size.small`.
        public static let textSizeSmall: CGFloat = 16

        /// Token `text.size-min.display`.
        public static let textSizeMinDisplay: CGFloat = 44

        /// Token `text.size-min.figure`.
        public static let textSizeMinFigure: CGFloat = 44

        /// Token `text.size-min.h1`.
        public static let textSizeMinH1: CGFloat = 38

        /// Token `text.size-min.h2`.
        public static let textSizeMinH2: CGFloat = 30

        /// Token `text.size-min.h3`.
        public static let textSizeMinH3: CGFloat = 22
    }
}
