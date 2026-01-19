# MLX Swift Tensor Puzzles

> Solve puzzles to improve your MLX Swift skills!

[![Swift 5.9+](https://img.shields.io/badge/Swift-5.9+-orange.svg)](https://swift.org)
[![Platform](https://img.shields.io/badge/platform-macOS%2014%2B%20%7C%20iOS%2017%2B-blue.svg)](https://developer.apple.com)
[![MLX Swift](https://img.shields.io/badge/MLX-0.10.0+-green.svg)](https://github.com/ml-explore/mlx-swift)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

A collection of 21 progressive tensor manipulation puzzles designed to teach you how to work with Apple's [MLX framework](https://github.com/ml-explore/mlx-swift) through hands-on problem-solving.

Inspired by Sasha Rush's original [Tensor Puzzles](https://github.com/srush/Tensor-Puzzles) and the [tinygrad adaptation](https://github.com/obadakhalili/tinygrad-tensor-puzzles), this project brings the same learning methodology to the Swift/Apple ecosystem.

## 🎯 Philosophy

When learning a tensor framework, it's tempting to search for the "magic function" that solves your specific problem. However, tensor APIs are extremely expressive—**most operations can be implemented from first principles** using just broadcasting and basic arithmetic.

These puzzles teach you to think in terms of tensor operations by imposing strict constraints:
- ✅ **One-line solutions** (<80 characters)
- ✅ **Basic operations only** (arithmetic, comparisons, indexing, matmul)
- ❌ **No high-level functions** (no `.sum()`, `.reshape()`, etc.)

## 🚀 Quick Start

### Installation

Add this package to your Swift project using Swift Package Manager:

```swift
dependencies: [
    .package(url: "https://github.com/YOUR_USERNAME/mlx-swift-tensor-puzzles.git", from: "1.0.0")
]
```

Or clone the repository:

```bash
git clone https://github.com/YOUR_USERNAME/mlx-swift-tensor-puzzles.git
cd mlx-swift-tensor-puzzles
swift build
```

### Your First Puzzle

```swift
import MLX
import MLXTensorPuzzles

// Puzzle 1: Create a vector of all ones
// Spec: [0, 0, 0, 0, 0] → [1, 1, 1, 1, 1]

func ones(_ i: Int) -> MLXArray {
    // Your solution here (hint: use arange)
    arange(i) * 0 + 1
}

// Test it!
let result = ones(5)
print(result)  // [1, 1, 1, 1, 1]
```

### Running Tests

```bash
swift test
```

## 📚 The Rules

### Allowed Operations

You can use these operations in your solutions:

| Operation | Syntax | Example |
|-----------|--------|---------|
| **Arithmetic** | `+`, `-`, `*`, `/` | `a + b`, `a * 2` |
| **Comparison** | `==`, `!=`, `<`, `<=`, `>`, `>=` | `a > 0` |
| **Matrix Multiplication** | `@` | `a @ b` |
| **Shape Access** | `.shape`, `.ndim`, `.size` | `a.shape[0]` |
| **Indexing** | `[...]`, `.expandedDimensions()` | `a[..<5]`, `a.expandedDimensions(axis: 1)` |
| **Primitives** | `arange(i)`, `where(cond, a, b)` | `arange(10)` |
| **Previous Solutions** | Any puzzle you've solved | `ones(5)` |

### Forbidden Operations

❌ No reduction methods: `.sum()`, `.max()`, `.min()`, etc.
❌ No reshaping: `.reshape()`, `.view()`, `.squeeze()`, etc.
❌ No constructors: `MLXArray()` (except in `arange`)
❌ No other MLX built-in functions

### Primitive Functions

Two fundamental building blocks replace loops and conditionals:

```swift
// Replaces for-loops
func arange(_ i: Int) -> MLXArray {
    MLXArray(Array(0..<i).map { Int32($0) })
}

// Replaces if-statements
func `where`(_ condition: MLXArray, _ a: MLXArray, _ b: MLXArray) -> MLXArray {
    condition.asType(.float32) * a + (1 - condition.asType(.float32)) * b
}
```

## 🧩 The Puzzles

| # | Name | Description | Difficulty |
|---|------|-------------|------------|
| 1 | `ones` | Vector of all ones | ⭐ |
| 2 | `sum` | Sum of a vector | ⭐⭐ |
| 3 | `outer` | Outer product | ⭐⭐ |
| 4 | `diag` | Extract diagonal | ⭐⭐ |
| 5 | `eye` | Identity matrix | ⭐⭐ |
| 6 | `triu` | Upper triangular | ⭐⭐ |
| 7 | `cumsum` | Cumulative sum | ⭐⭐⭐ |
| 8 | `diff` | Running difference | ⭐⭐⭐ |
| 9 | `vstack` | Vertical stack | ⭐⭐ |
| 10 | `roll` | Circular shift | ⭐⭐⭐ |
| 11 | `flip` | Reverse vector | ⭐⭐ |
| 12 | `compress` | Filter with mask | ⭐⭐⭐⭐ |
| 13 | `padTo` | Pad or truncate | ⭐⭐⭐ |
| 14 | `sequenceMask` | Sequence masking | ⭐⭐⭐ |
| 15 | `bincount` | Count occurrences | ⭐⭐⭐⭐ |
| 16 | `scatterAdd` | Scatter addition | ⭐⭐⭐⭐ |
| 17 | `flatten` | Flatten 2D to 1D | ⭐⭐⭐ |
| 18 | `linspace` | Linear interpolation | ⭐⭐⭐ |
| 19 | `heaviside` | Step function | ⭐⭐⭐ |
| 20 | `repeat` | Repeat vector | ⭐⭐⭐ |
| 21 | `bucketize` | Assign to buckets | ⭐⭐⭐⭐⭐ |

## 📖 Detailed Examples

### Puzzle 2: Sum

**Goal:** Compute the sum of a vector using only matrix multiplication and `ones`.

**Spec:**
```swift
func sumSpec(_ a: [Float]) -> [Float] {
    var total: Float = 0
    for i in 0..<a.count {
        total += a[i]
    }
    return [total]
}
```

**Solution:**
```swift
func sum(_ a: MLXArray) -> MLXArray {
    ones(a.shape[0]) @ a  // Matrix-vector multiply: [1,1,1] @ [2,3,4] = [9]
}
```

**How it works:**
- `ones(3)` creates `[1, 1, 1]`
- `@` performs dot product: `1*2 + 1*3 + 1*4 = 9`
- Result: `[9]`

### Puzzle 3: Outer Product

**Goal:** Create the outer product of two vectors using broadcasting.

**Spec:**
```swift
// outer([1, 2], [3, 4, 5]) = [[3, 4, 5],
//                              [6, 8, 10]]
```

**Solution:**
```swift
func outer(_ a: MLXArray, _ b: MLXArray) -> MLXArray {
    a.expandedDimensions(axis: 1) * b
}
```

**How it works:**
- `a.expandedDimensions(axis: 1)` reshapes `[2]` → `[2, 1]`: `[[1], [2]]`
- Broadcasting: `[[1], [2]] * [3, 4, 5]` → `[[3, 4, 5], [6, 8, 10]]`

## 🎓 Broadcasting Tutorial

Broadcasting is the key to solving these puzzles. MLX follows NumPy broadcasting rules:

### Rules

1. **Align dimensions from the right**
2. **Dimensions are compatible if:**
   - They are equal, OR
   - One of them is 1

### Examples

```swift
// Example 1: Vector + Scalar
[1, 2, 3]        // shape: [3]
5                // shape: [1] (scalar)
= [6, 7, 8]      // shape: [3]

// Example 2: Matrix + Row Vector
[[1, 2, 3],      // shape: [2, 3]
 [4, 5, 6]]
+
[10, 20, 30]     // shape: [3] → broadcast to [1, 3]
=
[[11, 22, 33],   // shape: [2, 3]
 [14, 25, 36]]

// Example 3: Column Vector * Row Vector = Matrix
[[1],            // shape: [3, 1]
 [2],
 [3]]
*
[10, 20]         // shape: [2] → broadcast to [1, 2]
=
[[10, 20],       // shape: [3, 2]
 [20, 40],
 [30, 60]]
```

## 🏗️ Project Structure

```
mlx-swift-tensor-puzzles/
├── Package.swift                      # Swift package manifest
├── README.md                          # This file
├── LICENSE                            # MIT License
├── Sources/
│   └── MLXTensorPuzzles/
│       ├── Primitives.swift           # arange, where, operators
│       ├── Types.swift                # MLXType shape annotations
│       ├── Testing.swift              # Test utilities
│       ├── Visualization.swift        # Console visualization
│       ├── Puzzles.swift              # All 21 puzzle stubs
│       └── Solutions/
│           └── Solutions.swift        # Reference implementations
├── Tests/
│   └── MLXTensorPuzzlesTests/
│       └── AllPuzzlesTests.swift      # Comprehensive test suite
└── Examples/
    └── Playground.swift               # Interactive examples
```

## 🌟 Why MLX Swift?

- **Native Apple Performance**: Optimized for Apple Silicon (M1/M2/M3/M4)
- **On-Device ML**: Build privacy-focused ML apps
- **Swift Integration**: Leverage Swift's type safety and modern syntax
- **Unified Memory**: Seamless CPU/GPU data sharing
- **Growing Ecosystem**: Active development by Apple's ML team

## 📚 Additional Resources

- [MLX Swift Documentation](https://ml-explore.github.io/mlx-swift/MLX/documentation/mlx/)
- [MLX Python Documentation](https://ml-explore.github.io/mlx/)
- [Original Tensor Puzzles](https://github.com/srush/Tensor-Puzzles)
- [Tinygrad Tensor Puzzles](https://github.com/obadakhalili/tinygrad-tensor-puzzles)
- [NumPy Broadcasting](https://numpy.org/doc/stable/user/basics.broadcasting.html)

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **Sasha Rush** - Original [Tensor Puzzles](https://github.com/srush/Tensor-Puzzles) concept
- **Obada Khalili** - [Tinygrad adaptation](https://github.com/obadakhalili/tinygrad-tensor-puzzles)
- **Apple ML Team** - [MLX Framework](https://github.com/ml-explore/mlx)

## 🐕 Happy Puzzling!

Remember: The goal isn't just to solve the puzzles, but to develop intuition for how tensor operations work. Take your time, experiment, and don't be afraid to visualize your intermediate steps!

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  🧩 Solve all 21 puzzles 🧩
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

**Star ⭐ this repo if you find it helpful!**
