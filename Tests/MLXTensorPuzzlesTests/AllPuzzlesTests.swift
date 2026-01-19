import XCTest
import MLX
@testable import MLXTensorPuzzles

final class MLXTensorPuzzlesTests: XCTestCase {

    // MARK: - Test 1: ones
    func testOnes() {
        let test = makeTest1D(
            "ones",
            solution: onesSolution,
            spec: onesSpec
        )
        XCTAssertTrue(runTest(test))
    }

    // MARK: - Test 2: sum
    func testSum() {
        let test = makeTest1D(
            "sum",
            solution: sumSolution,
            spec: { a in sumSpec(a) }
        )
        XCTAssertTrue(runTest(test))
    }

    // MARK: - Test 3: outer
    func testOuter() {
        let test = makeTest2D(
            "outer",
            solution: outerSolution,
            spec: outerSpec
        )
        XCTAssertTrue(runTest(test))
    }

    // MARK: - Test 4: diag
    func testDiag() {
        print("Testing diag...")
        var passed = 0
        let numTests = 10

        for _ in 0..<numTests {
            let size = Int.random(in: 3...8)
            let input = (0..<size * size).map { _ in Float.random(in: -10...10) }
            let inputMatrix = (0..<size).map { i in
                Array(input[(i * size)..<((i + 1) * size)])
            }
            let inputArray = MLXArray(input, [size, size])

            let expected = diagSpec(inputMatrix)
            let expectedArray = MLXArray(expected)

            let result = diagSolution(inputArray)

            let allClose = MLX.allClose(result, expectedArray, rtol: 1e-5, atol: 1e-5).item(Bool.self)

            if allClose {
                passed += 1
            } else {
                XCTFail("diag test failed")
                return
            }
        }

        print("  \(passed)/\(numTests) tests passed 🐶")
        XCTAssertEqual(passed, numTests)
    }

    // MARK: - Test 5: eye
    func testEye() {
        let test = makeTestSize(
            "eye",
            solution: eyeSolution,
            spec: eyeSpec
        )
        XCTAssertTrue(runTest(test))
    }

    // MARK: - Test 6: triu
    func testTriu() {
        let test = makeTestSize(
            "triu",
            solution: triuSolution,
            spec: triuSpec
        )
        XCTAssertTrue(runTest(test))
    }

    // MARK: - Test 7: cumsum
    func testCumsum() {
        let test = makeTest1D(
            "cumsum",
            solution: cumsumSolution,
            spec: cumsumSpec
        )
        XCTAssertTrue(runTest(test))
    }

    // MARK: - Test 8: diff
    func testDiff() {
        print("Testing diff...")
        var passed = 0
        let numTests = 10

        for _ in 0..<numTests {
            let size = Int.random(in: 3...10)
            let input = (0..<size).map { _ in Float.random(in: -10...10) }
            let inputArray = MLXArray(input)

            let expected = diffSpec(input)
            let expectedArray = MLXArray(expected)

            let result = diffSolution(inputArray, size)

            let allClose = MLX.allClose(result, expectedArray, rtol: 1e-5, atol: 1e-5).item(Bool.self)

            if allClose {
                passed += 1
            }
        }

        print("  \(passed)/\(numTests) tests passed 🐶")
        XCTAssertEqual(passed, numTests)
    }

    // MARK: - Test 9: vstack
    func testVstack() {
        print("Testing vstack...")
        var passed = 0
        let numTests = 10

        for _ in 0..<numTests {
            let size = Int.random(in: 3...10)
            let input1 = (0..<size).map { _ in Float.random(in: -10...10) }
            let input2 = (0..<size).map { _ in Float.random(in: -10...10) }
            let inputArray1 = MLXArray(input1)
            let inputArray2 = MLXArray(input2)

            let expected = vstackSpec(input1, input2)
            let expectedFlat = expected.flatMap { $0 }
            let expectedArray = MLXArray(expectedFlat, [2, size])

            let result = vstackSolution(inputArray1, inputArray2)

            let allClose = MLX.allClose(result, expectedArray, rtol: 1e-5, atol: 1e-5).item(Bool.self)

            if allClose {
                passed += 1
            }
        }

        print("  \(passed)/\(numTests) tests passed 🐶")
        XCTAssertEqual(passed, numTests)
    }

    // MARK: - Test 10: roll
    func testRoll() {
        print("Testing roll...")
        var passed = 0
        let numTests = 10

        for _ in 0..<numTests {
            let size = Int.random(in: 3...10)
            let input = (0..<size).map { _ in Float.random(in: -10...10) }
            let inputArray = MLXArray(input)

            let expected = rollSpec(input)
            let expectedArray = MLXArray(expected)

            let result = rollSolution(inputArray, size)

            let allClose = MLX.allClose(result, expectedArray, rtol: 1e-5, atol: 1e-5).item(Bool.self)

            if allClose {
                passed += 1
            }
        }

        print("  \(passed)/\(numTests) tests passed 🐶")
        XCTAssertEqual(passed, numTests)
    }

    // MARK: - Test 11: flip
    func testFlip() {
        print("Testing flip...")
        var passed = 0
        let numTests = 10

        for _ in 0..<numTests {
            let size = Int.random(in: 3...10)
            let input = (0..<size).map { _ in Float.random(in: -10...10) }
            let inputArray = MLXArray(input)

            let expected = flipSpec(input)
            let expectedArray = MLXArray(expected)

            let result = flipSolution(inputArray, size)

            let allClose = MLX.allClose(result, expectedArray, rtol: 1e-5, atol: 1e-5).item(Bool.self)

            if allClose {
                passed += 1
            }
        }

        print("  \(passed)/\(numTests) tests passed 🐶")
        XCTAssertEqual(passed, numTests)
    }

    // MARK: - Test 12: compress
    func testCompress() {
        print("Testing compress...")
        var passed = 0
        let numTests = 10

        for _ in 0..<numTests {
            let size = Int.random(in: 5...10)
            let mask = (0..<size).map { _ in Bool.random() }
            let values = (0..<size).map { _ in Float.random(in: -10...10) }
            let maskArray = MLXArray(mask.map { $0 ? Float(1) : Float(0) })
            let valuesArray = MLXArray(values)

            let expected = compressSpec(mask, values)
            let expectedArray = MLXArray(expected)

            let result = compressSolution(maskArray, valuesArray, size)

            let allClose = MLX.allClose(result, expectedArray, rtol: 1e-4, atol: 1e-4).item(Bool.self)

            if allClose {
                passed += 1
            }
        }

        print("  \(passed)/\(numTests) tests passed 🐶")
        XCTAssertEqual(passed, numTests)
    }

    // MARK: - Test 13: padTo
    func testPadTo() {
        print("Testing padTo...")
        var passed = 0
        let numTests = 10

        for _ in 0..<numTests {
            let i = Int.random(in: 3...8)
            let j = Int.random(in: 3...12)
            let input = (0..<i).map { _ in Float.random(in: -10...10) }
            let inputArray = MLXArray(input)

            let expected = padToSpec(input, i, j)
            let expectedArray = MLXArray(expected)

            let result = padToSolution(inputArray, i, j)

            let allClose = MLX.allClose(result, expectedArray, rtol: 1e-5, atol: 1e-5).item(Bool.self)

            if allClose {
                passed += 1
            }
        }

        print("  \(passed)/\(numTests) tests passed 🐶")
        XCTAssertEqual(passed, numTests)
    }

    // MARK: - Test 14: sequenceMask
    func testSequenceMask() {
        print("Testing sequenceMask...")
        var passed = 0
        let numTests = 10

        for _ in 0..<numTests {
            let rows = Int.random(in: 3...6)
            let cols = Int.random(in: 5...10)
            let values = (0..<rows).map { _ in
                (0..<cols).map { _ in Float.random(in: -10...10) }
            }
            let lengths = (0..<rows).map { _ in Int.random(in: 0...cols) }

            let valuesFlat = values.flatMap { $0 }
            let valuesArray = MLXArray(valuesFlat, [rows, cols])
            let lengthsArray = MLXArray(lengths.map { Int32($0) })

            let expected = sequenceMaskSpec(values, lengths)
            let expectedFlat = expected.flatMap { $0 }
            let expectedArray = MLXArray(expectedFlat, [rows, cols])

            let result = sequenceMaskSolution(valuesArray, lengthsArray)

            let allClose = MLX.allClose(result, expectedArray, rtol: 1e-5, atol: 1e-5).item(Bool.self)

            if allClose {
                passed += 1
            }
        }

        print("  \(passed)/\(numTests) tests passed 🐶")
        XCTAssertEqual(passed, numTests)
    }

    // MARK: - Test 15: bincount
    func testBincount() {
        print("Testing bincount...")
        var passed = 0
        let numTests = 10

        for _ in 0..<numTests {
            let size = Int.random(in: 5...15)
            let maxVal = Int.random(in: 5...10)
            let input = (0..<size).map { _ in Int.random(in: 0..<maxVal) }
            let inputArray = MLXArray(input.map { Int32($0) })

            let expected = bincountSpec(input, maxVal)
            let expectedArray = MLXArray(expected)

            let result = bincountSolution(inputArray, maxVal)

            let allClose = MLX.allClose(result, expectedArray, rtol: 1e-5, atol: 1e-5).item(Bool.self)

            if allClose {
                passed += 1
            }
        }

        print("  \(passed)/\(numTests) tests passed 🐶")
        XCTAssertEqual(passed, numTests)
    }

    // MARK: - Test 16: scatterAdd
    func testScatterAdd() {
        print("Testing scatterAdd...")
        var passed = 0
        let numTests = 10

        for _ in 0..<numTests {
            let size = Int.random(in: 5...10)
            let outputSize = Int.random(in: 8...15)
            let values = (0..<size).map { _ in Float.random(in: -10...10) }
            let links = (0..<size).map { _ in Int.random(in: 0..<outputSize) }
            let valuesArray = MLXArray(values)
            let linksArray = MLXArray(links.map { Int32($0) })

            let expected = scatterAddSpec(values, links, outputSize)
            let expectedArray = MLXArray(expected)

            let result = scatterAddSolution(valuesArray, linksArray, outputSize)

            let allClose = MLX.allClose(result, expectedArray, rtol: 1e-4, atol: 1e-4).item(Bool.self)

            if allClose {
                passed += 1
            }
        }

        print("  \(passed)/\(numTests) tests passed 🐶")
        XCTAssertEqual(passed, numTests)
    }

    // MARK: - Test 17: flatten
    func testFlatten() {
        print("Testing flatten...")
        var passed = 0
        let numTests = 10

        for _ in 0..<numTests {
            let rows = Int.random(in: 3...6)
            let cols = Int.random(in: 3...6)
            let input = (0..<rows).map { _ in
                (0..<cols).map { _ in Float.random(in: -10...10) }
            }
            let inputFlat = input.flatMap { $0 }
            let inputArray = MLXArray(inputFlat, [rows, cols])

            let expected = flattenSpec(input)
            let expectedArray = MLXArray(expected)

            let result = flattenSolution(inputArray, rows, cols)

            let allClose = MLX.allClose(result, expectedArray, rtol: 1e-5, atol: 1e-5).item(Bool.self)

            if allClose {
                passed += 1
            }
        }

        print("  \(passed)/\(numTests) tests passed 🐶")
        XCTAssertEqual(passed, numTests)
    }

    // MARK: - Test 18: linspace
    func testLinspace() {
        print("Testing linspace...")
        var passed = 0
        let numTests = 10

        for _ in 0..<numTests {
            let start = Float.random(in: -10...10)
            let end = Float.random(in: -10...10)
            let n = Int.random(in: 3...20)
            let startArray = MLXArray([start])
            let endArray = MLXArray([end])

            let expected = linspaceSpec(start, end, n)
            let expectedArray = MLXArray(expected)

            let result = linspaceSolution(startArray, endArray, n)

            let allClose = MLX.allClose(result, expectedArray, rtol: 1e-5, atol: 1e-5).item(Bool.self)

            if allClose {
                passed += 1
            }
        }

        print("  \(passed)/\(numTests) tests passed 🐶")
        XCTAssertEqual(passed, numTests)
    }

    // MARK: - Test 19: heaviside
    func testHeaviside() {
        print("Testing heaviside...")
        var passed = 0
        let numTests = 10

        for _ in 0..<numTests {
            let size = Int.random(in: 5...10)
            var a = (0..<size).map { _ in Float.random(in: -10...10) }
            // Ensure some zeros for testing
            if size > 2 {
                a[0] = 0
                a[size - 1] = 0
            }
            let b = (0..<size).map { _ in Float.random(in: -10...10) }
            let aArray = MLXArray(a)
            let bArray = MLXArray(b)

            let expected = heavisideSpec(a, b)
            let expectedArray = MLXArray(expected)

            let result = heavisideSolution(aArray, bArray)

            let allClose = MLX.allClose(result, expectedArray, rtol: 1e-5, atol: 1e-5).item(Bool.self)

            if allClose {
                passed += 1
            }
        }

        print("  \(passed)/\(numTests) tests passed 🐶")
        XCTAssertEqual(passed, numTests)
    }

    // MARK: - Test 20: repeat
    func testRepeat() {
        print("Testing repeat...")
        var passed = 0
        let numTests = 10

        for _ in 0..<numTests {
            let size = Int.random(in: 3...8)
            let d = Int.random(in: 2...6)
            let input = (0..<size).map { _ in Float.random(in: -10...10) }
            let inputArray = MLXArray(input)
            let dArray = MLXArray([Int32(d)])

            let expected = repeatSpec(input, d)
            let expectedFlat = expected.flatMap { $0 }
            let expectedArray = MLXArray(expectedFlat, [d, size])

            let result = repeatSolution(inputArray, dArray)

            let allClose = MLX.allClose(result, expectedArray, rtol: 1e-5, atol: 1e-5).item(Bool.self)

            if allClose {
                passed += 1
            }
        }

        print("  \(passed)/\(numTests) tests passed 🐶")
        XCTAssertEqual(passed, numTests)
    }

    // MARK: - Test 21: bucketize
    func testBucketize() {
        print("Testing bucketize...")
        var passed = 0
        let numTests = 10

        for _ in 0..<numTests {
            let size = Int.random(in: 5...10)
            let numBoundaries = Int.random(in: 3...6)
            let values = (0..<size).map { _ in Float.random(in: -20...20) }
            var boundaries = (0..<numBoundaries).map { _ in Float.random(in: -15...15) }
            boundaries.sort()

            let valuesArray = MLXArray(values)
            let boundariesArray = MLXArray(boundaries)

            let expected = bucketizeSpec(values, boundaries)
            let expectedArray = MLXArray(expected.map { Int32($0) })

            let result = bucketizeSolution(valuesArray, boundariesArray)

            let match = MLX.arrayEqual(result, expectedArray).item(Bool.self)

            if match {
                passed += 1
            }
        }

        print("  \(passed)/\(numTests) tests passed 🐶")
        XCTAssertEqual(passed, numTests)
    }
}
