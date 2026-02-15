## 2024-05-23 - [Optimize FP8 Lookup Tables]
**Learning:** Global lookup tables in Swift are safe but slow inside hot loops due to bounds checking. Accessing them via `withUnsafeBufferPointer` and using the pointer subscript is significantly faster for mass conversion.
**Action:** When working with tensor conversion or pixel processing loops, check for global array lookups and switch to `UnsafeBufferPointer` access.
