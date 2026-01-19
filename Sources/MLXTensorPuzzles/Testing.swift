import MLX
import Foundation

/// Test configuration and execution utilities
public struct TestConfig {
    /// Number of random test cases to generate
    public var numTests: Int = 10

    /// Random seed for reproducibility
    public var seed: UInt64 = 42

    /// Whether to print detailed output
    public var verbose: Bool = false

    public init(numTests: Int = 10, seed: UInt64 = 42, verbose: Bool = false) {
        self.numTests = numTests
        self.seed = seed
        self.verbose = verbose
    }
}

/// Creates a test for a puzzle solution
/// - Parameters:
///   - title: Name of the puzzle
///   - solution: User's implementation
///   - spec: Reference specification (imperative loop-based)
///   - config: Test configuration
/// - Returns: A test function that validates the solution
public func makeTest1D(
    _ title: String,
    solution: @escaping (MLXArray) -> MLXArray,
    spec: @escaping ([Float]) -> [Float],
    config: TestConfig = TestConfig()
) -> () -> Bool {
    return {
        print("Testing \(title)...")
        var passed = 0

        for testNum in 0..<config.numTests {
            // Generate random input
            let size = Int.random(in: 3...10)
            let input = (0..<size).map { _ in Float.random(in: -10...10) }
            let inputArray = MLXArray(input)

            // Get expected output from spec
            let expected = spec(input)
            let expectedArray = MLXArray(expected)

            // Get solution output
            let result = solution(inputArray)

            // Compare
            let allClose = MLX.allClose(result, expectedArray, rtol: 1e-5, atol: 1e-5).item(Bool.self)

            if allClose {
                passed += 1
                if config.verbose {
                    print("  Test \(testNum + 1)/\(config.numTests): ✓")
                }
            } else {
                print("  Test \(testNum + 1)/\(config.numTests): ✗")
                print("    Input: \(input)")
                print("    Expected: \(expected)")
                print("    Got: \(result.asArray(Float.self))")
                return false
            }
        }

        print("  \(passed)/\(config.numTests) tests passed 🐶")
        return passed == config.numTests
    }
}

/// Creates a test for a 2-input puzzle solution
public func makeTest2D(
    _ title: String,
    solution: @escaping (MLXArray, MLXArray) -> MLXArray,
    spec: @escaping ([Float], [Float]) -> [[Float]],
    config: TestConfig = TestConfig()
) -> () -> Bool {
    return {
        print("Testing \(title)...")
        var passed = 0

        for testNum in 0..<config.numTests {
            // Generate random inputs
            let size1 = Int.random(in: 3...8)
            let size2 = Int.random(in: 3...8)
            let input1 = (0..<size1).map { _ in Float.random(in: -10...10) }
            let input2 = (0..<size2).map { _ in Float.random(in: -10...10) }
            let inputArray1 = MLXArray(input1)
            let inputArray2 = MLXArray(input2)

            // Get expected output from spec
            let expected = spec(input1, input2)
            let expectedFlat = expected.flatMap { $0 }
            let expectedArray = MLXArray(expectedFlat, [size1, size2])

            // Get solution output
            let result = solution(inputArray1, inputArray2)

            // Compare
            let allClose = MLX.allClose(result, expectedArray, rtol: 1e-5, atol: 1e-5).item(Bool.self)

            if allClose {
                passed += 1
                if config.verbose {
                    print("  Test \(testNum + 1)/\(config.numTests): ✓")
                }
            } else {
                print("  Test \(testNum + 1)/\(config.numTests): ✗")
                print("    Input1: \(input1)")
                print("    Input2: \(input2)")
                print("    Expected shape: \(expectedArray.shape)")
                print("    Got shape: \(result.shape)")
                return false
            }
        }

        print("  \(passed)/\(config.numTests) tests passed 🐶")
        return passed == config.numTests
    }
}

/// Creates a test for size-based puzzle solutions
public func makeTestSize(
    _ title: String,
    solution: @escaping (Int) -> MLXArray,
    spec: @escaping (Int) -> [[Float]],
    config: TestConfig = TestConfig()
) -> () -> Bool {
    return {
        print("Testing \(title)...")
        var passed = 0

        for testNum in 0..<config.numTests {
            let size = Int.random(in: 3...10)

            // Get expected output from spec
            let expected = spec(size)
            let expectedFlat = expected.flatMap { $0 }
            let expectedArray = MLXArray(expectedFlat, [size, size])

            // Get solution output
            let result = solution(size)

            // Compare
            let allClose = MLX.allClose(result, expectedArray, rtol: 1e-5, atol: 1e-5).item(Bool.self)

            if allClose {
                passed += 1
                if config.verbose {
                    print("  Test \(testNum + 1)/\(config.numTests): ✓")
                }
            } else {
                print("  Test \(testNum + 1)/\(config.numTests): ✗")
                print("    Size: \(size)")
                print("    Expected shape: \(expectedArray.shape)")
                print("    Got shape: \(result.shape)")
                return false
            }
        }

        print("  \(passed)/\(config.numTests) tests passed 🐶")
        return passed == config.numTests
    }
}

/// Runs a test and displays results
/// - Parameter test: Test function from makeTest
/// - Returns: true if all tests pass
@discardableResult
public func runTest(_ test: () -> Bool) -> Bool {
    test()
}

/// Run multiple tests and report aggregate results
/// - Parameter tests: Array of test functions
/// - Returns: true if all tests pass
@discardableResult
public func runAllTests(_ tests: [() -> Bool]) -> Bool {
    var totalPassed = 0

    for test in tests {
        if test() {
            totalPassed += 1
        }
    }

    print("\n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
    print("  Total: \(totalPassed)/\(tests.count) puzzles solved")
    print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")

    return totalPassed == tests.count
}
