import ArgumentParser
import Diffusion
import Foundation
#if os(Linux)
  import Glibc
#else
  import Darwin
#endif
import ModelOp
import ModelZoo
import NNC

extension ModelVersion: ExpressibleByArgument {}

final class Progress {
  var lastProgress: Float = 0
  var lastUpdate: Date = Date()

  func update(_ progress: Float) {
    let now = Date()
    // Update at most every 0.1 seconds or if finished
    guard progress >= 1.0 || (progress > lastProgress && now.timeIntervalSince(lastUpdate) > 0.1)
    else { return }

    lastProgress = progress
    lastUpdate = now

    let percentage = Int(min(progress, 1.0) * 100)
    let barLength = 20
    let filledLength = Int(min(progress, 1.0) * Float(barLength))
    let bar = String(repeating: "=", count: filledLength)
      + String(repeating: " ", count: barLength - filledLength)

    // Use stderr to avoid polluting stdout (which might be used for JSON output)
    let message = "\rConverting... [\(bar)] \(percentage)%"

    #if os(Linux)
      fputs(message, Glibc.stderr)
      fflush(Glibc.stderr)
    #else
      fputs(message, Darwin.stderr)
      fflush(Darwin.stderr)
    #endif

    if progress >= 1.0 {
      #if os(Linux)
        fputs("\n", Glibc.stderr)
      #else
        fputs("\n", Darwin.stderr)
      #endif
    }
  }
}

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
