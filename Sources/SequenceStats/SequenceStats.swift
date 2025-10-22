
extension Sequence where Element: StatNumber {

    /// Computes summary statistics for the sequence.
    /// - Returns: `Stats`
    public var stats: Stats<Element> {

        var sumOfSquares: Double = 0
        var stats = Stats<Element>()

        /// Single pass calculation
        for value in self {
            stats.min = Swift.min(stats.min ?? value, value)
            stats.max = Swift.max(stats.max ?? value, value)
            stats.sum = (stats.sum ?? .zero) + value
            stats.count += 1
            let d = value.asDouble
            sumOfSquares += d * d
        }

        /// Check for empty sequence
        guard stats.count > 0, let sum = stats.sum else { return stats }

        /// Calculate mean, stdDev and variance
        stats.mean = sum.asDouble / Double(stats.count)
        let averageSquared = stats.mean * stats.mean
        let averageOfSquares = sumOfSquares / Double(stats.count)

        // Use max(0, ..) to guard against tiny negative variance due to rounding
        stats.variance = Swift.max(0, averageOfSquares - averageSquared)
        stats.standardDeviation = stats.variance.squareRoot()

        return stats
    }
}

