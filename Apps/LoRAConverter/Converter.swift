import ArgumentParser
import Diffusion
import Foundation
import ModelOp
import ModelZoo
import NNC
#if os(Linux)
  import Glibc
#else
  import Darwin
#endif

extension ModelVersion: ExpressibleByArgument {}

@main
struct Converter: ParsableCommand {
  @Option(
    name: .shortAndLong,
    help: "The LoRA file that is either the safetensors or the PyTorch checkpoint.")
  var file: String
  @Option(name: .shortAndLong, help: "The name of the LoRA.")
  var name: String
  @Option(help: "The model version for this LoRA.")
  var version: ModelVersion?
  @Option(help: "The model network scale factor for this LoRA.")
  var scaleFactor: Double?
  @Option(name: .shortAndLong, help: "The directory to write the output files to.")
  var outputDirectory: String

  final class Progress {
    var lastProgress: Float = 0
    func update(_ progress: Float) {
      guard progress > lastProgress + 0.005 || progress >= 1.0 else { return }
      lastProgress = progress
      let width = 40
      let percent = Int(progress * 100)
      let filled = Int(progress * Float(width))
      let empty = width - filled
      let bar = String(repeating: "=", count: filled) + String(repeating: " ", count: empty)
      let output = "\r[\(bar)] \(percent)%"
      #if os(Linux)
        fputs(output, Glibc.stderr)
        if progress >= 1.0 {
          fputs("\n", Glibc.stderr)
        }
        fflush(Glibc.stderr)
      #else
        fputs(output, stderr)
        if progress >= 1.0 {
          fputs("\n", stderr)
        }
        fflush(stderr)
      #endif
    }
  }

  private struct Specification: Codable {
    var name: String
    var file: String
    var version: ModelVersion
    var TIEmbedding: Bool
    var textEmbeddingLength: Int
    var isLoHa: Bool
  }

  mutating func run() throws {
    ModelZoo.externalUrls = [URL(fileURLWithPath: outputDirectory)]
    let fileName = Importer.cleanup(filename: name) + "_lora_f16.ckpt"
    let scaleFactor = scaleFactor ?? 1.0
    let progress = Progress()
    let (modelVersion, didImportTIEmbedding, textEmbeddingLength, isLoHa) = try LoRAImporter.import(
      downloadedFile: file, name: name, filename: fileName, scaleFactor: scaleFactor,
      forceVersion: version
    ) {
      progress.update($0)
    }
    let specification = Specification(
      name: name, file: fileName, version: modelVersion, TIEmbedding: didImportTIEmbedding,
      textEmbeddingLength: textEmbeddingLength, isLoHa: isLoHa)
    let jsonEncoder = JSONEncoder()
    jsonEncoder.keyEncodingStrategy = .convertToSnakeCase
    jsonEncoder.outputFormatting = .prettyPrinted
    let jsonData = try jsonEncoder.encode(specification)
    print(String(decoding: jsonData, as: UTF8.self))
  }
}
