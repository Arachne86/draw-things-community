## 2025-10-24 - CLI Progress Feedback
**Learning:** CLI tools often lack visible feedback for long-running operations, leading to user uncertainty ("is it frozen?"). Adding a simple text-based progress bar using `\r` and `stderr` provides immediate value without polluting `stdout` (which is often used for machine-readable output).
**Action:** When working on CLI tools, always check for empty progress callbacks and implement a standard `Progress` class that handles cross-platform `stderr` writing.
