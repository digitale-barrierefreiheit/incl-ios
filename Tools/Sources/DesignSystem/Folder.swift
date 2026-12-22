import Foundation

/// A folder of the library whose whole content the tool writes.
struct Folder {
    /// Where the folder is.
    let url: URL

    /// Replaces everything in the folder.
    ///
    /// - Parameter files: The new files and what stands in them, by their paths in the folder.
    /// - Throws: An error if a file cannot be written.
    func replaceContents(with files: [String: String]) throws {
        try? FileManager.default.removeItem(at: url)
        for (path, content) in files {
            let file = url.appending(path: path)
            try FileManager.default.createDirectory(
                at: file.deletingLastPathComponent(),
                withIntermediateDirectories: true
            )
            try Data(content.utf8).write(to: file)
        }
    }
}
