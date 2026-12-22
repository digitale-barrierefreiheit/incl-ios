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
    mutating func add(_ name: String, svg: String) {
        files["\(name).imageset/\(name).svg"] = svg.replacing("currentColor", with: "#000") + "\n"
        files["\(name).imageset/Contents.json"] = """
            {
              "images" : [
                {
                  "filename" : "\(name).svg",
                  "idiom" : "universal"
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
