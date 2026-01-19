import MLX
import Foundation

/// ANSI color codes for terminal output
enum ANSIColor: String {
    case reset = "\u{001B}[0m"
    case dim = "\u{001B}[2m"
    case orange = "\u{001B}[38;5;208m"
    case yellow = "\u{001B}[33m"
    case blue = "\u{001B}[34m"
    case green = "\u{001B}[32m"
    case red = "\u{001B}[31m"
    case cyan = "\u{001B}[36m"
    case magenta = "\u{001B}[35m"
}

/// Visualization utilities for tensor puzzles
public struct Visualizer {
    /// Maximum values to display in a single line
    private static let maxDisplayValues = 20

    /// Draw a 1D array as colored blocks or values
    /// - Parameters:
    ///   - array: The array to visualize
    ///   - name: Label for the array
    ///   - showValues: If true, show numeric values; otherwise show color blocks
    public static func draw1D(_ array: MLXArray, name: String = "", showValues: Bool = false) {
        let values = array.asArray(Float.self)

        if !name.isEmpty {
            print("  \(name):", terminator: " ")
        }

        if showValues {
            print("[", terminator: "")
            for (i, val) in values.enumerated() {
                if i > 0 { print(", ", terminator: "") }
                print(String(format: "%.1f", val), terminator: "")
                if i >= Self.maxDisplayValues {
                    print(", ...", terminator: "")
                    break
                }
            }
            print("]")
        } else {
            print("[", terminator: "")
            for (i, val) in values.enumerated() {
                let color = colorForValue(val)
                print("\(color.rawValue)■\(ANSIColor.reset.rawValue)", terminator: "")
                if i >= Self.maxDisplayValues {
                    print("...", terminator: "")
                    break
                }
            }
            print("]")
        }
    }

    /// Draw a 2D array as colored blocks or values
    /// - Parameters:
    ///   - array: The 2D array to visualize
    ///   - name: Label for the array
    ///   - showValues: If true, show numeric values; otherwise show color blocks
    public static func draw2D(_ array: MLXArray, name: String = "", showValues: Bool = false) {
        let shape = array.shape
        guard shape.count == 2 else {
            print("Error: draw2D requires a 2D array")
            return
        }

        if !name.isEmpty {
            print("  \(name):")
        }

        let values = array.asArray(Float.self)
        let rows = shape[0]
        let cols = shape[1]

        for i in 0..<min(rows, 10) {
            print("    [", terminator: "")
            for j in 0..<min(cols, Self.maxDisplayValues) {
                let idx = i * cols + j
                let val = values[idx]

                if showValues {
                    if j > 0 { print(", ", terminator: "") }
                    print(String(format: "%4.1f", val), terminator: "")
                } else {
                    let color = colorForValue(val)
                    print("\(color.rawValue)■\(ANSIColor.reset.rawValue)", terminator: "")
                }
            }
            if cols > Self.maxDisplayValues {
                print(showValues ? ", ..." : "...", terminator: "")
            }
            print("]")
        }
        if rows > 10 {
            print("    ...")
        }
    }

    /// Choose color based on value
    /// - Parameter value: The numeric value
    /// - Returns: ANSI color code
    private static func colorForValue(_ value: Float) -> ANSIColor {
        if abs(value) < 0.01 {
            return .dim
        } else if value > 0 {
            return value > 5 ? .orange : .yellow
        } else {
            return .blue
        }
    }

    /// Draw a boolean array with green/red colors
    /// - Parameters:
    ///   - array: The boolean array
    ///   - name: Label for the array
    public static func drawBool(_ array: MLXArray, name: String = "") {
        let values = array.asArray(Bool.self)

        if !name.isEmpty {
            print("  \(name):", terminator: " ")
        }

        print("[", terminator: "")
        for (i, val) in values.enumerated() {
            let color: ANSIColor = val ? .green : .red
            print("\(color.rawValue)●\(ANSIColor.reset.rawValue)", terminator: "")
            if i >= Self.maxDisplayValues {
                print("...", terminator: "")
                break
            }
        }
        print("]")
    }
}

/// Draws examples comparing inputs and outputs
/// - Parameters:
///   - title: Name of the operation
///   - examples: Array of example cases with labeled tensors
///   - displayValues: Show numeric values instead of color blocks
public func drawExamples(
    _ title: String,
    examples: [(input: MLXArray, output: MLXArray)],
    displayValues: Bool = false
) {
    print("\n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
    print("  \(title)")
    print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")

    for (i, example) in examples.enumerated() {
        print("Example \(i + 1):")
        let inputDim = example.input.ndim
        let outputDim = example.output.ndim

        if inputDim == 1 {
            Visualizer.draw1D(example.input, name: "input", showValues: displayValues)
        } else if inputDim == 2 {
            Visualizer.draw2D(example.input, name: "input", showValues: displayValues)
        }

        if outputDim == 1 {
            Visualizer.draw1D(example.output, name: "output", showValues: displayValues)
        } else if outputDim == 2 {
            Visualizer.draw2D(example.output, name: "output", showValues: displayValues)
        }

        print()
    }

    print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n")
}

/// Draw comparison between expected and actual results
/// - Parameters:
///   - title: Name of the test
///   - input: Input array
///   - expected: Expected output
///   - actual: Actual output from solution
///   - displayValues: Show numeric values
public func drawComparison(
    _ title: String,
    input: MLXArray,
    expected: MLXArray,
    actual: MLXArray,
    displayValues: Bool = true
) {
    print("\n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
    print("  \(title)")
    print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")

    if input.ndim == 1 {
        Visualizer.draw1D(input, name: "input", showValues: displayValues)
    } else {
        Visualizer.draw2D(input, name: "input", showValues: displayValues)
    }

    if expected.ndim == 1 {
        Visualizer.draw1D(expected, name: "expected", showValues: displayValues)
    } else {
        Visualizer.draw2D(expected, name: "expected", showValues: displayValues)
    }

    if actual.ndim == 1 {
        Visualizer.draw1D(actual, name: "actual", showValues: displayValues)
    } else {
        Visualizer.draw2D(actual, name: "actual", showValues: displayValues)
    }

    let match = MLX.allClose(expected, actual, rtol: 1e-5, atol: 1e-5).item(Bool.self)
    if match {
        print("\n  ✓ Match!")
    } else {
        print("\n  ✗ Mismatch")
    }

    print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n")
}
