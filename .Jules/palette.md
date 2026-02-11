## 2024-05-23 - CLI Progress Feedback
**Learning:** CLI tools (ModelConverter, LoRAConverter) were missing user feedback during long-running operations, despite the underlying libraries (ModelOp) exposing progress callbacks.
**Action:** Always check if underlying importer/converter classes expose a progress closure and implement a simple text-based progress bar in the CLI consumer. Remember to import Glibc/Darwin for fflush.
