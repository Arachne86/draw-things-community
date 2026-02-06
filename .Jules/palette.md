## 2026-02-06 - CLI UX and Error Handling
**Learning:** Command Line Interfaces are a form of UX. By implementing `LocalizedError` on Swift error enums, we can turn opaque error codes into helpful, actionable messages for the user.
**Action:** When working on CLIs, always implement `LocalizedError` for custom error types and consider the visual hierarchy of the output (banners, emojis) to improve readability.
