## 2026-02-21 - Optimize global array lookups in hot loops
**Learning:** In tight loops converting millions of tensor elements, Swift's array bounds checking adds significant overhead. Global lookup tables (like `F8_E4M3`) should be accessed via `withUnsafeBufferPointer` to skip these checks.
**Action:** Always check for array lookups inside hot loops (especially image/tensor processing) and switch to unsafe pointer arithmetic if safe bounds are guaranteed (e.g. UInt8 index into 256-element array).
