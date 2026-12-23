import CoreGraphics

/// A field in which people write, as it stands on its page.
struct WrittenField {
    /// The whole field, with its focus ring and with the count below it.
    let frame: CGRect

    /// The text in the field.
    let text: CGRect

    /// The line in which people write.
    let line: CGRect

    /// What people need to see while they write, the best first: the whole field, their line with what stands
    /// next to it, or at least their line.
    var parts: [CGRect] {
        [frame, lineWithRoom, line]
    }

    /// The line, with as much room above and below it as the text has in the field.
    ///
    /// In the last line, people then see the lower edge of the field and the count, too.
    private var lineWithRoom: CGRect {
        CGRect(
            x: line.minX,
            y: line.minY + frame.minY - text.minY,
            width: line.width,
            height: line.height + frame.height - text.height
        )
    }
}
