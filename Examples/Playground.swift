import MLX
import Foundation
import MLXTensorPuzzles

/// Interactive Playground for MLX Swift Tensor Puzzles
/// Run this file to experiment with the puzzles and visualize your solutions

// MARK: - Example 1: Testing ones

print("\n" + "━" * 40)
print("  Example 1: ones")
print("━" * 40)

// Your solution
func myOnes(_ i: Int) -> MLXArray {
    // TODO: Implement your solution here
    // Hint: arange(i) * 0 + 1
    fatalError("Not implemented")
}

// Uncomment to test:
// let result1 = myOnes(5)
// print("Result:", result1)

// Compare with reference solution
let reference1 = onesSolution(5)
print("Reference solution:", reference1)

// MARK: - Example 2: Testing sum

print("\n" + "━" * 40)
print("  Example 2: sum")
print("━" * 40)

func mySum(_ a: MLXArray) -> MLXArray {
    // TODO: Implement your solution here
    // Hint: Use ones and matrix multiplication
    fatalError("Not implemented")
}

// Test with sample data
let testInput2 = MLXArray([1.0, 2.0, 3.0, 4.0, 5.0])
print("Input:", testInput2)

// Uncomment to test:
// let result2 = mySum(testInput2)
// print("Your result:", result2)

let reference2 = sumSolution(testInput2)
print("Reference result:", reference2)

// MARK: - Example 3: Testing outer

print("\n" + "━" * 40)
print("  Example 3: outer")
print("━" * 40)

func myOuter(_ a: MLXArray, _ b: MLXArray) -> MLXArray {
    // TODO: Implement your solution here
    // Hint: Use expandedDimensions and broadcasting
    fatalError("Not implemented")
}

let testInput3a = MLXArray([1.0, 2.0, 3.0])
let testInput3b = MLXArray([4.0, 5.0])
print("Input a:", testInput3a)
print("Input b:", testInput3b)

// Uncomment to test:
// let result3 = myOuter(testInput3a, testInput3b)
// print("Your result:", result3)

let reference3 = outerSolution(testInput3a, testInput3b)
print("Reference result:\n", reference3)
print("Expected shape: [3, 2]")

// MARK: - Visualization Examples

print("\n" + "━" * 40)
print("  Visualization Examples")
print("━" * 40)

// Example: Visualizing arange
let arangeExample = arange(10)
Visualizer.draw1D(arangeExample, name: "arange(10)", showValues: true)

// Example: Visualizing ones
let onesExample = onesSolution(8)
Visualizer.draw1D(onesExample, name: "ones(8)", showValues: true)

// Example: Visualizing outer product
let outerA = MLXArray([1.0, 2.0, 3.0])
let outerB = MLXArray([1.0, 2.0, 3.0, 4.0])
let outerResult = outerSolution(outerA, outerB)
Visualizer.draw2D(outerResult, name: "outer([1,2,3], [1,2,3,4])", showValues: true)

// Example: Visualizing identity matrix
let eyeResult = eyeSolution(5)
Visualizer.draw2D(eyeResult, name: "eye(5)", showValues: false)

// Example: Visualizing upper triangular
let triuResult = triuSolution(5)
Visualizer.draw2D(triuResult, name: "triu(5)", showValues: false)

// MARK: - Interactive Testing

print("\n" + "━" * 40)
print("  Interactive Testing")
print("━" * 40)

// You can create custom tests here
func testCustom() {
    print("\nTesting custom solution...")

    // Example: Test your sum implementation
    let inputs = [
        MLXArray([1.0, 2.0, 3.0]),
        MLXArray([5.0, 5.0, 5.0, 5.0]),
        MLXArray([1.0])
    ]

    for (i, input) in inputs.enumerated() {
        print("\nTest case \(i + 1):")
        print("  Input:", input)

        let expected = sumSolution(input)
        print("  Expected:", expected)

        // Uncomment to test your solution:
        // let actual = mySum(input)
        // print("  Actual:", actual)
        // let match = MLX.allClose(expected, actual, rtol: 1e-5, atol: 1e-5).item(Bool.self)
        // print("  Match:", match ? "✓" : "✗")
    }
}

// Uncomment to run custom tests:
// testCustom()

// MARK: - Progressive Challenge

print("\n" + "━" * 40)
print("  Progressive Challenge")
print("━" * 40)

print("""

Try solving the puzzles in this order:

Beginner:
  1. ones     - Create a vector of 1s
  2. sum      - Sum a vector
  3. outer    - Outer product
  5. eye      - Identity matrix

Intermediate:
  6. triu     - Upper triangular
  7. cumsum   - Cumulative sum
  9. vstack   - Stack vectors
  11. flip    - Reverse a vector

Advanced:
  12. compress   - Filter with mask
  15. bincount   - Count occurrences
  17. flatten    - Flatten 2D to 1D
  21. bucketize  - Assign to buckets

Good luck! 🐕
""")

// MARK: - Tips

print("\n" + "━" * 40)
print("  Tips & Tricks")
print("━" * 40)

print("""

Key Techniques:

1. Broadcasting:
   - Use expandedDimensions to add new axes
   - [3] * [1, 4] broadcasts to [3, 4]

2. Masking:
   - Create boolean masks with comparisons
   - Convert to float with .asType(.float32)

3. Fancy Indexing:
   - a[arange(5)] selects elements by indices
   - a[i, j] for 2D indexing

4. Building Blocks:
   - Use previous puzzle solutions
   - cumsum uses triu from puzzle 6

5. Visualization:
   - Use Visualizer.draw1D() for debugging
   - Use Visualizer.draw2D() for matrices

""")

print("━" * 40)
print("  Happy Puzzling! 🧩")
print("━" * 40 + "\n")
