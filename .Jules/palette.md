## 2024-05-23 - CLI Progress vs. Data Output
**Learning:** CLI tools designed for piping (JSON output) become broken if interactive elements like progress bars are sent to stdout.
**Action:** Always direct interactive feedback (progress bars, spinners) to stderr, preserving stdout for data.
