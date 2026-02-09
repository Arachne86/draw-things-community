## 2024-05-22 - Missing Swift Toolchain
**Learning:** The development environment lacks a complete Swift toolchain (swiftc, swift, swift-format), preventing local compilation, execution, and linting of Swift code.
**Action:** Rely on manual code inspection and known performance patterns without runtime verification. Ensure syntax and logic are correct by reading the code carefully.

## 2024-05-22 - Global Array Lookup Optimization
**Learning:** Accessing global arrays in Swift hot loops incurs bounds checking overhead. Wrapping the loop in `withUnsafeBufferPointer` eliminates this.
**Action:** Always wrap global array lookups in hot loops with `withUnsafeBufferPointer` for performance.
