/// A protocol for numbers that can participate in statistics computations.
/// Types conforming to `StatNumber` must be comparable, support addition,
/// and provide a way to convert to `Double` for aggregate computations.
public protocol StatNumber: Comparable, AdditiveArithmetic {
    /// Convert the value to `Double` for statistical calculations.
    var asDouble: Double { get }
}

// MARK: - Integer type Conformances

extension BinaryInteger {
    @inlinable public var asDouble: Double { Double(self) }
}

extension Int: StatNumber {}
extension Int8: StatNumber {}
extension Int16: StatNumber {}
extension Int32: StatNumber {}
extension Int64: StatNumber {}
extension UInt: StatNumber {}
extension UInt8: StatNumber {}
extension UInt16: StatNumber {}
extension UInt32: StatNumber {}
extension UInt64: StatNumber {}

// MARK: - Floating point type Conformances

extension BinaryFloatingPoint {
    /// Let the compiler optimise for Double types to simply return self
    @inlinable public var asDouble: Double { Double(self) }
}
extension Double: StatNumber {}
extension Float: StatNumber {}
