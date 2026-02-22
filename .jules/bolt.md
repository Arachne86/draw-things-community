## 2024-05-22 - [Swift Array Bounds Checks in Hot Loops]
**Learning:** In Swift, accessing global arrays (like lookup tables) inside tight loops incurs significant overhead due to bounds checking. This is especially critical for tensor operations where millions of elements are processed.
**Action:** Always wrap such loops with `withUnsafeBufferPointer` to obtain a direct pointer to the underlying buffer, bypassing bounds checks and enabling better compiler optimization (e.g., vectorization).
