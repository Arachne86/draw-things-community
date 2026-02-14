# Palette's Journal

## 2024-05-23 - Micro-interactions in CLI tools
**Learning:** Even backend CLI tools can benefit greatly from frontend-style micro-interactions. Users often stare at a blank screen during long conversions, assuming the process might have hung.
**Action:** Always provide visual feedback (progress bars, spinners) for operations taking > 1 second. Use `stderr` for feedback to keep `stdout` clean for piped output.
