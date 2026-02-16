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
    var lastProgress = -1
    let isTTY = isatty(FileHandle.standardError.fileDescriptor) != 0
    let (modelVersion, didImportTIEmbedding, textEmbeddingLength, isLoHa) = try LoRAImporter.import(
      downloadedFile: file, name: name, filename: fileName, scaleFactor: scaleFactor,
      forceVersion: version
    ) { progress in
      let p = Int(progress * 100)
      if p > lastProgress {
        lastProgress = p
        if isTTY {
          fputs(String(format: "\rConverting... %3d%%", p), stderr)
          fflush(stderr)
        } else {
          if p % 10 == 0 {
            fputs(String(format: "Converting... %3d%%\n", p), stderr)
            fflush(stderr)
          }
        }
      }
    }
    if isTTY {
      fputs("\n", stderr)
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
