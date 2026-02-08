# Palette's Journal

## 2026-02-08 - CLI Error Messaging
**Learning:** Swift's `ArgumentParser` handles thrown errors gracefully, but `LocalizedError` conformance is key to providing user-friendly output instead of raw error codes or generic messages.
**Action:** When working on CLI tools, always check if custom error types conform to `LocalizedError` to improve the feedback loop for users.
