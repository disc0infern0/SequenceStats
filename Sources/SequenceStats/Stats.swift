/// No import Foundation needed !

// MARK: - Stats
/// A value type returned from the `stats` extension on Sequence
public struct Stats<Element: StatNumber> {
    public var min: Element?
    public var max: Element?
    public var sum: Element?
    public var count: Int = .zero
    public var mean: Double = .zero
    public var standardDeviation: Double = .zero /// Population (not sample) standard deviation
    public var variance: Double = .zero /// Used by some six sigma practioners
}
