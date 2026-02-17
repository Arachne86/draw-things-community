## 2026-02-17 - Global Array Lookups in Hot Loops
**Learning:** Accessing global Swift arrays (like `F8_E4M3`) inside hot loops incurs bounds checking overhead.
**Action:** Use `withUnsafeBufferPointer` to capture the array buffer and access it directly within the loop to bypass bounds checks and improve performance.
