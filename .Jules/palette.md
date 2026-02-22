## 2024-05-22 - CLI Progress Indicators
**Learning:** Even for backend CLI tools, lack of feedback during long operations (like model conversion) causes user anxiety. Adding a simple ASCII progress bar transforms the experience from "Is it stuck?" to "It's working".
**Action:** Always check if long-running CLI tasks have progress reporting. Use stderr for feedback to keep stdout clean for machine-readable output.
