import MLX
import Foundation

// MARK: - Puzzle 1: ones

/// Create a vector of all ones
/// - Parameter i: Length of the vector
/// - Returns: Vector of shape [i] filled with 1s
public func onesSpec(_ i: Int) -> [Float] {
    var out = [Float](repeating: 0, count: i)
    for idx in 0..<i {
        out[idx] = 1
    }
    return out
}

/// Puzzle 1: Create a vector of all ones
/// - Parameter i: Length of the vector
/// - Returns: Vector of shape [i] filled with 1s
public func ones(_ i: Int) -> MLXArray {
    fatalError("Not implemented - replace with your one-liner solution")
}

// MARK: - Puzzle 2: sum

/// Compute the sum of a vector
/// - Parameter a: Input vector
/// - Returns: Sum as a single-element array
public func sumSpec(_ a: [Float]) -> [Float] {
    var total: Float = 0
    for i in 0..<a.count {
        total += a[i]
    }
    return [total]
}

/// Puzzle 2: Compute the sum of a vector
/// - Parameter a: Input vector
/// - Returns: Scalar (1-element array) containing the sum
public func sum(_ a: MLXArray) -> MLXArray {
    fatalError("Not implemented - replace with your one-liner solution")
}

// MARK: - Puzzle 3: outer

/// Compute the outer product of two vectors
/// - Parameters:
///   - a: First vector of shape [i]
///   - b: Second vector of shape [j]
/// - Returns: Matrix of shape [i, j] where out[i,j] = a[i] * b[j]
public func outerSpec(_ a: [Float], _ b: [Float]) -> [[Float]] {
    var out = [[Float]](repeating: [Float](repeating: 0, count: b.count), count: a.count)
    for i in 0..<a.count {
        for j in 0..<b.count {
            out[i][j] = a[i] * b[j]
        }
    }
    return out
}

/// Puzzle 3: Compute the outer product of two vectors
/// - Parameters:
///   - a: First vector of shape [i]
///   - b: Second vector of shape [j]
/// - Returns: Matrix of shape [i, j]
public func outer(_ a: MLXArray, _ b: MLXArray) -> MLXArray {
    fatalError("Not implemented - replace with your one-liner solution")
}

// MARK: - Puzzle 4: diag

/// Extract the diagonal of a square matrix
/// - Parameter a: Square matrix of shape [i, i]
/// - Returns: Vector of shape [i] containing diagonal elements
public func diagSpec(_ a: [[Float]]) -> [Float] {
    var out = [Float](repeating: 0, count: a.count)
    for i in 0..<a.count {
        out[i] = a[i][i]
    }
    return out
}

/// Puzzle 4: Extract the diagonal of a square matrix
/// - Parameter a: Square matrix of shape [i, i]
/// - Returns: Vector of shape [i]
public func diag(_ a: MLXArray) -> MLXArray {
    fatalError("Not implemented - replace with your one-liner solution")
}

// MARK: - Puzzle 5: eye

/// Create an identity matrix
/// - Parameter j: Size of the square matrix
/// - Returns: Identity matrix of shape [j, j]
public func eyeSpec(_ j: Int) -> [[Float]] {
    var out = [[Float]](repeating: [Float](repeating: 0, count: j), count: j)
    for i in 0..<j {
        out[i][i] = 1
    }
    return out
}

/// Puzzle 5: Create an identity matrix
/// - Parameter j: Size of the square matrix
/// - Returns: Identity matrix of shape [j, j]
public func eye(_ j: Int) -> MLXArray {
    fatalError("Not implemented - replace with your one-liner solution")
}

// MARK: - Puzzle 6: triu

/// Create an upper triangular matrix of ones
/// - Parameter j: Size of the square matrix
/// - Returns: Upper triangular matrix of shape [j, j]
public func triuSpec(_ j: Int) -> [[Float]] {
    var out = [[Float]](repeating: [Float](repeating: 0, count: j), count: j)
    for i in 0..<j {
        for k in 0..<j {
            out[i][k] = i <= k ? 1 : 0
        }
    }
    return out
}

/// Puzzle 6: Create an upper triangular matrix of ones
/// - Parameter j: Size of the square matrix
/// - Returns: Upper triangular matrix of shape [j, j]
public func triu(_ j: Int) -> MLXArray {
    fatalError("Not implemented - replace with your one-liner solution")
}

// MARK: - Puzzle 7: cumsum

/// Compute cumulative sum
/// - Parameter a: Input vector
/// - Returns: Vector where out[i] = sum(a[0:i+1])
public func cumsumSpec(_ a: [Float]) -> [Float] {
    var out = [Float](repeating: 0, count: a.count)
    var total: Float = 0
    for i in 0..<a.count {
        total += a[i]
        out[i] = total
    }
    return out
}

/// Puzzle 7: Compute cumulative sum
/// - Parameter a: Input vector
/// - Returns: Vector where out[i] = sum(a[0:i+1])
public func cumsum(_ a: MLXArray) -> MLXArray {
    fatalError("Not implemented - replace with your one-liner solution")
}

// MARK: - Puzzle 8: diff

/// Compute running difference (first element unchanged)
/// - Parameter a: Input vector
/// - Returns: Vector where out[0]=a[0], out[i]=a[i]-a[i-1]
public func diffSpec(_ a: [Float]) -> [Float] {
    var out = [Float](repeating: 0, count: a.count)
    out[0] = a[0]
    for i in 1..<a.count {
        out[i] = a[i] - a[i - 1]
    }
    return out
}

/// Puzzle 8: Compute running difference
/// - Parameters:
///   - a: Input vector
///   - i: Length of vector
/// - Returns: Vector where out[0]=a[0], out[i]=a[i]-a[i-1]
public func diff(_ a: MLXArray, _ i: Int) -> MLXArray {
    fatalError("Not implemented - replace with your one-liner solution")
}

// MARK: - Puzzle 9: vstack

/// Stack two vectors vertically into a matrix
/// - Parameters:
///   - a: First vector
///   - b: Second vector (same length)
/// - Returns: Matrix of shape [2, i]
public func vstackSpec(_ a: [Float], _ b: [Float]) -> [[Float]] {
    var out = [[Float]](repeating: [Float](repeating: 0, count: a.count), count: 2)
    for i in 0..<a.count {
        out[0][i] = a[i]
        out[1][i] = b[i]
    }
    return out
}

/// Puzzle 9: Stack two vectors vertically
/// - Parameters:
///   - a: First vector
///   - b: Second vector
/// - Returns: Matrix of shape [2, i]
public func vstack(_ a: MLXArray, _ b: MLXArray) -> MLXArray {
    fatalError("Not implemented - replace with your one-liner solution")
}

// MARK: - Puzzle 10: roll

/// Circular shift by 1 position
/// - Parameter a: Input vector
/// - Returns: Vector shifted left by 1, wrapping around
public func rollSpec(_ a: [Float]) -> [Float] {
    var out = [Float](repeating: 0, count: a.count)
    for i in 0..<a.count {
        let srcIdx = (i + 1) % a.count
        out[i] = a[srcIdx]
    }
    return out
}

/// Puzzle 10: Circular shift by 1 position
/// - Parameters:
///   - a: Input vector
///   - i: Length of vector
/// - Returns: Vector shifted left by 1
public func roll(_ a: MLXArray, _ i: Int) -> MLXArray {
    fatalError("Not implemented - replace with your one-liner solution")
}

// MARK: - Puzzle 11: flip

/// Reverse a vector
/// - Parameter a: Input vector
/// - Returns: Reversed vector
public func flipSpec(_ a: [Float]) -> [Float] {
    var out = [Float](repeating: 0, count: a.count)
    for i in 0..<a.count {
        out[i] = a[a.count - i - 1]
    }
    return out
}

/// Puzzle 11: Reverse a vector
/// - Parameters:
///   - a: Input vector
///   - i: Length of vector
/// - Returns: Reversed vector
public func flip(_ a: MLXArray, _ i: Int) -> MLXArray {
    fatalError("Not implemented - replace with your one-liner solution")
}

// MARK: - Puzzle 12: compress

/// Keep only masked entries, left-aligned with zeros padding
/// - Parameters:
///   - g: Boolean mask
///   - v: Values to filter
/// - Returns: Compressed array (masked values moved to front)
public func compressSpec(_ g: [Bool], _ v: [Float]) -> [Float] {
    var out = [Float](repeating: 0, count: g.count)
    var j = 0
    for i in 0..<g.count {
        if g[i] {
            out[j] = v[i]
            j += 1
        }
    }
    return out
}

/// Puzzle 12: Keep only masked entries, left-aligned
/// - Parameters:
///   - g: Boolean mask
///   - v: Values to filter
///   - i: Length
/// - Returns: Compressed array
public func compress(_ g: MLXArray, _ v: MLXArray, _ i: Int) -> MLXArray {
    fatalError("Not implemented - replace with your one-liner solution")
}

// MARK: - Puzzle 13: padTo

/// Pad or truncate vector to target size
/// - Parameters:
///   - a: Input vector
///   - i: Original length
///   - j: Target length
/// - Returns: Vector of length j (padded with 0s or truncated)
public func padToSpec(_ a: [Float], _ i: Int, _ j: Int) -> [Float] {
    var out = [Float](repeating: 0, count: j)
    for k in 0..<min(i, j) {
        out[k] = a[k]
    }
    return out
}

/// Puzzle 13: Pad or truncate to target size
/// - Parameters:
///   - a: Input vector
///   - i: Original length
///   - j: Target length
/// - Returns: Vector of length j
public func padTo(_ a: MLXArray, _ i: Int, _ j: Int) -> MLXArray {
    fatalError("Not implemented - replace with your one-liner solution")
}

// MARK: - Puzzle 14: sequenceMask

/// Apply sequence masking (pad out to length per batch)
/// - Parameters:
///   - values: Input matrix [i, j]
///   - length: Length for each row [i]
/// - Returns: Masked matrix where values beyond length are zeroed
public func sequenceMaskSpec(_ values: [[Float]], _ length: [Int]) -> [[Float]] {
    var out = [[Float]](repeating: [Float](repeating: 0, count: values[0].count), count: values.count)
    for i in 0..<values.count {
        for j in 0..<values[0].count {
            out[i][j] = j < length[i] ? values[i][j] : 0
        }
    }
    return out
}

/// Puzzle 14: Apply sequence masking
/// - Parameters:
///   - values: Input matrix [i, j]
///   - length: Length for each row [i]
/// - Returns: Masked matrix
public func sequenceMask(_ values: MLXArray, _ length: MLXArray) -> MLXArray {
    fatalError("Not implemented - replace with your one-liner solution")
}

// MARK: - Puzzle 15: bincount

/// Count occurrences of each value
/// - Parameters:
///   - a: Input array of non-negative integers
///   - j: Output size (max value + 1)
/// - Returns: Count of each value from 0 to j-1
public func bincountSpec(_ a: [Int], _ j: Int) -> [Float] {
    var out = [Float](repeating: 0, count: j)
    for i in 0..<a.count {
        out[a[i]] += 1
    }
    return out
}

/// Puzzle 15: Count occurrences of each value
/// - Parameters:
///   - a: Input array of integers
///   - j: Output size
/// - Returns: Count array
public func bincount(_ a: MLXArray, _ j: Int) -> MLXArray {
    fatalError("Not implemented - replace with your one-liner solution")
}

// MARK: - Puzzle 16: scatterAdd

/// Add values at specified indices
/// - Parameters:
///   - values: Values to scatter
///   - link: Target indices for each value
///   - j: Output size
/// - Returns: Array where out[link[i]] += values[i]
public func scatterAddSpec(_ values: [Float], _ link: [Int], _ j: Int) -> [Float] {
    var out = [Float](repeating: 0, count: j)
    for i in 0..<values.count {
        out[link[i]] += values[i]
    }
    return out
}

/// Puzzle 16: Add values at specified indices
/// - Parameters:
///   - values: Values to scatter
///   - link: Target indices
///   - j: Output size
/// - Returns: Scattered array
public func scatterAdd(_ values: MLXArray, _ link: MLXArray, _ j: Int) -> MLXArray {
    fatalError("Not implemented - replace with your one-liner solution")
}

// MARK: - Puzzle 17: flatten

/// Flatten 2D array to 1D
/// - Parameters:
///   - a: Input matrix
///   - i: Number of rows
///   - j: Number of columns
/// - Returns: Flattened array of length i*j
public func flattenSpec(_ a: [[Float]]) -> [Float] {
    var out = [Float](repeating: 0, count: a.count * a[0].count)
    var k = 0
    for i in 0..<a.count {
        for j in 0..<a[0].count {
            out[k] = a[i][j]
            k += 1
        }
    }
    return out
}

/// Puzzle 17: Flatten 2D array to 1D
/// - Parameters:
///   - a: Input matrix
///   - i: Number of rows
///   - j: Number of columns
/// - Returns: Flattened array
public func flatten(_ a: MLXArray, _ i: Int, _ j: Int) -> MLXArray {
    fatalError("Not implemented - replace with your one-liner solution")
}

// MARK: - Puzzle 18: linspace

/// Generate linearly spaced values
/// - Parameters:
///   - start: Start value
///   - end: End value
///   - n: Number of points
/// - Returns: n evenly spaced values from start to end
public func linspaceSpec(_ start: Float, _ end: Float, _ n: Int) -> [Float] {
    var out = [Float](repeating: 0, count: n)
    for k in 0..<n {
        let denom = max(1, n - 1)
        out[k] = start + (end - start) * Float(k) / Float(denom)
    }
    return out
}

/// Puzzle 18: Generate linearly spaced values
/// - Parameters:
///   - start: Start value (scalar array)
///   - end: End value (scalar array)
///   - n: Number of points
/// - Returns: Array of n values
public func linspace(_ start: MLXArray, _ end: MLXArray, _ n: Int) -> MLXArray {
    fatalError("Not implemented - replace with your one-liner solution")
}

// MARK: - Puzzle 19: heaviside

/// Heaviside step function
/// - Parameters:
///   - a: Input values
///   - b: Values to use when a == 0
/// - Returns: 0 where a<0, b where a==0, 1 where a>0
public func heavisideSpec(_ a: [Float], _ b: [Float]) -> [Float] {
    var out = [Float](repeating: 0, count: a.count)
    for k in 0..<a.count {
        if a[k] == 0 {
            out[k] = b[k]
        } else {
            out[k] = a[k] > 0 ? 1 : 0
        }
    }
    return out
}

/// Puzzle 19: Heaviside step function
/// - Parameters:
///   - a: Input values
///   - b: Values to use when a == 0
/// - Returns: Step function result
public func heaviside(_ a: MLXArray, _ b: MLXArray) -> MLXArray {
    fatalError("Not implemented - replace with your one-liner solution")
}

// MARK: - Puzzle 20: repeat

/// Repeat a vector d times
/// - Parameters:
///   - a: Input vector
///   - d: Number of repetitions
/// - Returns: Matrix of shape [d, i] with a repeated
public func repeatSpec(_ a: [Float], _ d: Int) -> [[Float]] {
    var out = [[Float]](repeating: [Float](repeating: 0, count: a.count), count: d)
    for i in 0..<d {
        for k in 0..<a.count {
            out[i][k] = a[k]
        }
    }
    return out
}

/// Puzzle 20: Repeat a vector d times
/// - Parameters:
///   - a: Input vector
///   - d: Number of repetitions (as scalar array)
/// - Returns: Matrix of shape [d, i]
public func `repeat`(_ a: MLXArray, _ d: MLXArray) -> MLXArray {
    fatalError("Not implemented - replace with your one-liner solution")
}

// MARK: - Puzzle 21: bucketize

/// Assign values to buckets based on boundaries
/// - Parameters:
///   - v: Values to bucketize
///   - boundaries: Sorted bucket boundaries
/// - Returns: Bucket index for each value
public func bucketizeSpec(_ v: [Float], _ boundaries: [Float]) -> [Int] {
    var out = [Int](repeating: 0, count: v.count)
    for i in 0..<v.count {
        out[i] = 0
        for j in 0..<boundaries.count {
            if v[i] >= boundaries[j] {
                out[i] = j + 1
            }
        }
    }
    return out
}

/// Puzzle 21: Assign values to buckets
/// - Parameters:
///   - v: Values to bucketize
///   - boundaries: Sorted bucket boundaries
/// - Returns: Bucket indices
public func bucketize(_ v: MLXArray, _ boundaries: MLXArray) -> MLXArray {
    fatalError("Not implemented - replace with your one-liner solution")
}
