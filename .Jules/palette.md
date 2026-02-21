## 2024-05-22 - CLI Progress Feedback
**Learning:** CLI tools performing long-running tasks without feedback can leave users uncertain if the process is hung. Simple text-based progress bars on stderr provide immediate value without interfering with stdout-based piping.
**Action:** Always implement progress reporting for operations taking more than a few seconds in CLI tools, ensuring output goes to stderr.
