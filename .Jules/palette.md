## 2024-05-23 - [Model Conversion Progress Bar]
**Learning:** CLI long-running processes (like model conversion) often have internal progress reporting mechanisms (callbacks) that are unused by the CLI wrapper.
**Action:** When auditing CLI tools for UX improvements, check the underlying library's method signatures for progress or callback parameters that can be surfaced to the user.
