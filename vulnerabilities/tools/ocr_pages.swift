import Foundation
import PDFKit
import Vision

struct RecoveredPage: Codable {
    let page: Int
    let text: String
}

let args = CommandLine.arguments
guard args.count >= 3, let document = PDFDocument(url: URL(fileURLWithPath: args[1])) else {
    FileHandle.standardError.write(Data("Usage: ocr_pages PDF zero-based-page ...\n".utf8))
    exit(2)
}

for raw in args.dropFirst(2) {
    guard let index = Int(raw), let page = document.page(at: index) else { exit(2) }
    let frame = page.bounds(for: .cropBox)
    let scale = 1760 / max(frame.width, frame.height)
    let image = page.thumbnail(of: CGSize(width: frame.width * scale, height: frame.height * scale), for: .cropBox)
    var box = CGRect(origin: .zero, size: image.size)
    guard let bitmap = image.cgImage(forProposedRect: &box, context: nil, hints: nil) else { exit(2) }
    let recognition = VNRecognizeTextRequest()
    recognition.recognitionLevel = .accurate
    recognition.recognitionLanguages = ["en-US"]
    recognition.usesLanguageCorrection = false
    try VNImageRequestHandler(cgImage: bitmap).perform([recognition])
    let text = (recognition.results ?? []).compactMap { $0.topCandidates(1).first?.string }.joined(separator: "\n")
    let result = try JSONEncoder().encode(RecoveredPage(page: index, text: text))
    print(String(decoding: result, as: UTF8.self))
}
