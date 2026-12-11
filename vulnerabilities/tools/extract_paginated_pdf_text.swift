import Foundation
import PDFKit

for name in CommandLine.arguments.dropFirst() {
    let path = URL(fileURLWithPath: name)
    guard let document = PDFDocument(url: path), !document.isLocked else {
        fatalError("Cannot open public PDF " + name)
    }
    let contents = (0..<document.pageCount).map { index in
        "--- PDF \(index + 1) ---\n" + (document.page(at: index)?.string ?? "")
    }.joined(separator: "\n")
    try contents.write(to: path.deletingPathExtension().appendingPathExtension("txt"),
                       atomically: true, encoding: .utf8)
    print("\(path.lastPathComponent) \(document.pageCount) pages \(contents.utf8.count) bytes")
}
