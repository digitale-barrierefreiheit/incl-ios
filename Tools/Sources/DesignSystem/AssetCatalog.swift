import Foundation

/// Drawings in the form in which Xcode puts them into an app.
struct AssetCatalog {
    /// What Xcode needs to know about the whole catalog.
    private static let contents = """
        {
          "info" : {
            "author" : "xcode",
            "version" : 1
          }
        }

        """

    /// The files of the catalog and what stands in them, by their paths.
    private(set) var files = ["Contents.json": contents]

    /// Adds a drawing, which takes the color of the text beside it and stays sharp at every size.
    ///
    /// - Parameters:
    ///   - name: The name by which the app finds the drawing.
    ///   - svg: The drawing.
    ///   - isMirrored: Whether the system mirrors the drawing where people read from right to left.
    mutating func add(_ name: String, svg: String, isMirrored: Bool = false) {
        files["\(name).imageset/\(name).svg"] = svg.replacing("currentColor", with: "#000") + "\n"
        files["\(name).imageset/Contents.json"] = settings(of: "\(name).svg", isMirrored: isMirrored)
    }

    /// Says how an app shows a drawing.
    ///
    /// - Parameters:
    ///   - file: The file with the drawing.
    ///   - isMirrored: Whether the system mirrors the drawing where people read from right to left.
    /// - Returns: The file that Xcode reads.
    private func settings(of file: String, isMirrored: Bool) -> String {
        let direction = isMirrored ? ",\n      \"language-direction\" : \"left-to-right\"" : ""
        return """
            {
              "images" : [
                {
                  "filename" : "\(file)",
                  "idiom" : "universal"\(direction)
                }
              ],
              "info" : {
                "author" : "xcode",
                "version" : 1
              },
              "properties" : {
                "preserves-vector-representation" : true,
                "template-rendering-intent" : "template"
              }
            }

            """
    }
}
