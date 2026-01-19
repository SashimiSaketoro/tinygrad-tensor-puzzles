import MLX
import Foundation

/// Replaces a for-loop with a range tensor
/// - Parameter i: Length of the range
/// - Returns: MLXArray containing [0, 1, 2, ..., i-1]
public func arange(_ i: Int) -> MLXArray {
    MLXArray(Array(0..<i).map { Int32($0) })
}

/// Replaces an if-statement with element-wise selection
/// - Parameters:
///   - condition: Boolean mask array
///   - a: Values to use where condition is true
///   - b: Values to use where condition is false
/// - Returns: Element-wise selection based on condition
public func `where`(_ condition: MLXArray, _ a: MLXArray, _ b: MLXArray) -> MLXArray {
    condition.asType(.float32) * a + (1 - condition.asType(.float32)) * b
}

/// Matrix multiplication operator for cleaner syntax
infix operator @: MultiplicationPrecedence

extension MLXArray {
    /// Matrix multiplication operator
    /// - Parameters:
    ///   - lhs: Left operand
    ///   - rhs: Right operand
    /// - Returns: Matrix product of lhs and rhs
    public static func @ (lhs: MLXArray, rhs: MLXArray) -> MLXArray {
        MLX.matmul(lhs, rhs)
    }
}

/// Custom comparison operators that return float arrays for arithmetic compatibility
extension MLXArray {
    /// Element-wise equality comparison returning float
    /// - Parameter other: Array to compare with
    /// - Returns: Float array (1.0 where equal, 0.0 otherwise)
    public func equalFloat(_ other: MLXArray) -> MLXArray {
        MLX.equal(self, other).asType(.float32)
    }

    /// Element-wise less-than-or-equal comparison returning float
    /// - Parameter other: Array to compare with
    /// - Returns: Float array (1.0 where true, 0.0 otherwise)
    public func lessOrEqualFloat(_ other: MLXArray) -> MLXArray {
        MLX.lessEqual(self, other).asType(.float32)
    }

    /// Element-wise greater-than comparison returning float
    /// - Parameter other: Array to compare with
    /// - Returns: Float array (1.0 where true, 0.0 otherwise)
    public func greaterFloat(_ other: MLXArray) -> MLXArray {
        MLX.greater(self, other).asType(.float32)
    }

    /// Element-wise greater-than-or-equal comparison returning float
    /// - Parameter other: Array to compare with
    /// - Returns: Float array (1.0 where true, 0.0 otherwise)
    public func greaterOrEqualFloat(_ other: MLXArray) -> MLXArray {
        MLX.greaterEqual(self, other).asType(.float32)
    }

    /// Element-wise less-than comparison returning float
    /// - Parameter other: Array to compare with
    /// - Returns: Float array (1.0 where true, 0.0 otherwise)
    public func lessFloat(_ other: MLXArray) -> MLXArray {
        MLX.lessThan(self, other).asType(.float32)
    }
}
