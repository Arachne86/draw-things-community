## 2024-05-22 - Combined Tensor Operations in Samplers
**Learning:** Sequential tensor operations like `d = A*x + B*y` followed by `x = x + C*d` can often be algebraically simplified into a single `x = D*x + E*y` operation. This saves intermediate tensor allocation and a kernel launch, which is significant in tight loops like diffusion sampling.
**Action:** Look for patterns where intermediate tensor results are used only once in linear combinations, and fuse them.
