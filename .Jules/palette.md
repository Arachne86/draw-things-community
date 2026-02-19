# Palette's Journal

## 2024-05-22 - CLI Progress Indicators
**Learning:** The project's CLI tools (ModelConverter, LoRAConverter) perform long-running operations but often leave the `progress` closure empty, leading to a lack of feedback for users. The `ModelImporter` architecture already supports fine-grained progress reporting via a float callback.
**Action:** When working on CLI tools in this repo, always check for available progress callbacks in the underlying importer/processor classes and implement a simple `stderr`-based progress bar to improve perceived performance and user confidence.
