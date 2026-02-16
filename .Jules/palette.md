## 2024-05-23 - CLI Progress Indicators
**Learning:** Users running long CLI processes (like model conversion) need immediate feedback to know the process hasn't hung. Outputting progress to `stderr` keeps `stdout` clean for pipable JSON output.
**Action:** Always implement TTY-aware progress bars for long-running CLI tasks, falling back to periodic updates for non-TTY environments.
