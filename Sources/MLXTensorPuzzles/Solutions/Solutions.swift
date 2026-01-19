import MLX
import Foundation

/// Reference solutions for all tensor puzzles
/// These demonstrate that each puzzle is solvable within the stated constraints

// MARK: - Solution 1: ones
public func onesSolution(_ i: Int) -> MLXArray {
    arange(i) * 0 + 1
}

// MARK: - Solution 2: sum
public func sumSolution(_ a: MLXArray) -> MLXArray {
    onesSolution(a.shape[0]) @ a
}

// MARK: - Solution 3: outer
public func outerSolution(_ a: MLXArray, _ b: MLXArray) -> MLXArray {
    a.expandedDimensions(axis: 1) * b
}

// MARK: - Solution 4: diag
public func diagSolution(_ a: MLXArray) -> MLXArray {
    let idx = arange(a.shape[0])
    return a[idx, idx]
}

// MARK: - Solution 5: eye
public func eyeSolution(_ j: Int) -> MLXArray {
    let indices = arange(j)
    return MLX.equal(indices.expandedDimensions(axis: 1), indices).asType(.float32)
}

// MARK: - Solution 6: triu
public func triuSolution(_ j: Int) -> MLXArray {
    let row = arange(j).expandedDimensions(axis: 1)
    let col = arange(j)
    return MLX.lessEqual(row, col).asType(.float32)
}

// MARK: - Solution 7: cumsum
public func cumsumSolution(_ a: MLXArray) -> MLXArray {
    triuSolution(a.shape[0]) @ a
}

// MARK: - Solution 8: diff
public func diffSolution(_ a: MLXArray, _ i: Int) -> MLXArray {
    let indices = arange(i)
    let prevIndices = MLX.maximum(indices - 1, MLXArray(0))
    let prev = a[prevIndices]
    let mask = MLX.greater(indices, MLXArray(0)).asType(.float32)
    return a - prev * mask
}

// MARK: - Solution 9: vstack
public func vstackSolution(_ a: MLXArray, _ b: MLXArray) -> MLXArray {
    let row = arange(2).expandedDimensions(axis: 1)
    let zero = MLXArray([0])
    return MLX.equal(row, zero).asType(.float32) * a + MLX.notEqual(row, zero).asType(.float32) * b
}

// MARK: - Solution 10: roll
public func rollSolution(_ a: MLXArray, _ i: Int) -> MLXArray {
    let indices = (arange(i) + 1) % MLXArray(i)
    return a[indices]
}

// MARK: - Solution 11: flip
public func flipSolution(_ a: MLXArray, _ i: Int) -> MLXArray {
    let indices = arange(i)
    let reversed = MLXArray(i - 1) - indices
    return a[reversed]
}

// MARK: - Solution 12: compress
public func compressSolution(_ g: MLXArray, _ v: MLXArray, _ i: Int) -> MLXArray {
    let gFloat = g.asType(.float32)
    let positions = cumsumSolution(gFloat) - 1
    let validMask = gFloat
    let indices = arange(i)
    let matchMask = MLX.equal(
        positions.expandedDimensions(axis: 1),
        indices.asType(.float32)
    ).asType(.float32)
    let values = (matchMask * validMask.expandedDimensions(axis: 1)) @ v
    return values
}

// MARK: - Solution 13: padTo
public func padToSolution(_ a: MLXArray, _ i: Int, _ j: Int) -> MLXArray {
    let indices = arange(j)
    let mask = MLX.lessThan(indices, MLXArray(i)).asType(.float32)
    let extended = a[MLX.minimum(indices, MLXArray(i - 1))]
    return extended * mask
}

// MARK: - Solution 14: sequenceMask
public func sequenceMaskSolution(_ values: MLXArray, _ length: MLXArray) -> MLXArray {
    let j = values.shape[1]
    let colIndices = arange(j)
    let mask = MLX.lessThan(colIndices, length.expandedDimensions(axis: 1)).asType(.float32)
    return values * mask
}

// MARK: - Solution 15: bincount
public func bincountSolution(_ a: MLXArray, _ j: Int) -> MLXArray {
    let bins = arange(j)
    let matches = MLX.equal(a.expandedDimensions(axis: 1), bins).asType(.float32)
    return sumSolution(matches)
}

// MARK: - Solution 16: scatterAdd
public func scatterAddSolution(_ values: MLXArray, _ link: MLXArray, _ j: Int) -> MLXArray {
    let indices = arange(j)
    let matches = MLX.equal(link.expandedDimensions(axis: 1), indices).asType(.float32)
    return matches @ values
}

// MARK: - Solution 17: flatten
public func flattenSolution(_ a: MLXArray, _ i: Int, _ j: Int) -> MLXArray {
    let linearIdx = arange(i * j)
    let row = linearIdx / MLXArray(j)
    let col = linearIdx % MLXArray(j)
    return a[row, col]
}

// MARK: - Solution 18: linspace
public func linspaceSolution(_ start: MLXArray, _ end: MLXArray, _ n: Int) -> MLXArray {
    let steps = arange(n).asType(.float32)
    let denom = MLXArray(Float(max(1, n - 1)))
    return start + (end - start) * steps / denom
}

// MARK: - Solution 19: heaviside
public func heavisideSolution(_ a: MLXArray, _ b: MLXArray) -> MLXArray {
    let isZero = MLX.equal(a, MLXArray(Float(0))).asType(.float32)
    let isPos = MLX.greater(a, MLXArray(Float(0))).asType(.float32)
    return isZero * b + isPos * MLXArray(Float(1))
}

// MARK: - Solution 20: repeat
public func repeatSolution(_ a: MLXArray, _ d: MLXArray) -> MLXArray {
    let dVal = d.item(Int.self)
    return onesSolution(dVal).expandedDimensions(axis: 1) * a
}

// MARK: - Solution 21: bucketize
public func bucketizeSolution(_ v: MLXArray, _ boundaries: MLXArray) -> MLXArray {
    let comparison = MLX.greaterEqual(
        v.expandedDimensions(axis: 1),
        boundaries
    ).asType(.float32)
    let buckets = sumSolution(comparison)
    return buckets.asType(.int32)
}

/// Mapping of puzzle names to solution functions for easy testing
public let solutionMap: [String: Any] = [
    "ones": onesSolution,
    "sum": sumSolution,
    "outer": outerSolution,
    "diag": diagSolution,
    "eye": eyeSolution,
    "triu": triuSolution,
    "cumsum": cumsumSolution,
    "diff": diffSolution,
    "vstack": vstackSolution,
    "roll": rollSolution,
    "flip": flipSolution,
    "compress": compressSolution,
    "padTo": padToSolution,
    "sequenceMask": sequenceMaskSolution,
    "bincount": bincountSolution,
    "scatterAdd": scatterAddSolution,
    "flatten": flattenSolution,
    "linspace": linspaceSolution,
    "heaviside": heavisideSolution,
    "repeat": repeatSolution,
    "bucketize": bucketizeSolution
]
