import Foundation

/// A file to which a link leads.
///
/// People see its format and its size before they open it.
public struct DbfFile: Equatable, Sendable {
    /// The number of bytes in a kilobyte, and of kilobytes in a megabyte.
    private static let kilo = 1024.0

    /// The name of the format, as people know it.
    private let format: String

    /// The size in bytes.
    private let bytes: Int

    /// Describes a file.
    ///
    /// - Parameters:
    ///   - format: The name of the format, as people know it, such as `PDF`.
    ///   - bytes: The size in bytes.
    public init(format: String, bytes: Int) {
        self.format = format
        self.bytes = bytes
    }

    /// The format and the size as they stand behind the words of a link.
    ///
    /// They stay together in one line.
    ///
    /// - Parameter locale: The language and the region of the app, which decide how a number is written.
    /// - Returns: The details in brackets, such as „(PDF, 388 KB)“.
    func details(in locale: Locale) -> String {
        "(\(format),\u{00A0}\(size(in: locale)))"
    }

    /// The size in whole kilobytes, at least one, or in megabytes.
    ///
    /// - Parameter locale: The language and the region of the app.
    /// - Returns: The number and its unit.
    private func size(in locale: Locale) -> String {
        let kilobytes = max(1, (Double(bytes) / Self.kilo).rounded())
        guard kilobytes >= Self.kilo else { return "\(Int(kilobytes))\u{202F}KB" }
        let megabytes = Double(bytes) / Self.kilo / Self.kilo
        return megabytes.formatted(.number.precision(.fractionLength(1)).locale(locale)) + "\u{202F}MB"
    }
}
