import MLX
import Foundation

/// Type alias for shape-annotated MLXArray
/// Usage: MLXType<["i", "j"]> represents a 2D array with dimensions i × j
///
/// This is a lightweight wrapper that provides documentation-level type safety
/// for tensor shapes without runtime enforcement.
public struct MLXType<Shape, Element = Float> {
    public let array: MLXArray

    /// Creates a shape-annotated MLXArray wrapper
    /// - Parameter array: The underlying MLXArray
    public init(_ array: MLXArray) {
        self.array = array
    }

    /// Convenience accessor for the underlying array
    public var value: MLXArray {
        array
    }
}

/// Shape dimension markers for documentation purposes
public enum ShapeDim {
    /// Named dimension (e.g., "i", "j", "batch")
    case named(String)

    /// Fixed size dimension (e.g., 2, 3, 10)
    case fixed(Int)

    /// Expression dimension (e.g., "i * j", "i + 1")
    case expression(String)
}

// MARK: - Convenience Extensions

extension MLXType {
    /// Access the shape of the underlying array
    public var shape: [Int] {
        array.shape
    }

    /// Access the number of dimensions
    public var ndim: Int {
        array.ndim
    }

    /// Access the total number of elements
    public var size: Int {
        array.size
    }
}

// MARK: - Conversion Extensions

extension MLXArray {
    /// Wrap this array with shape type annotation
    /// - Returns: MLXType wrapper with the specified shape
    public func typed<Shape, Element>(as _: Shape.Type = Shape.self, element: Element.Type = Float.self) -> MLXType<Shape, Element> {
        MLXType<Shape, Element>(self)
    }
}
