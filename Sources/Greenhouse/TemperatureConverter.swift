enum TemperatureError: Error, Equatable {
    case missing, nonFinite, belowAbsoluteZero, outOfRange
}

struct TemperatureConverter {
    static func convert(_ kelvin: Double?,
        allowed: ClosedRange<Double>? = nil) throws
        -> (celsius: Double, fahrenheit: Double) {
        guard let k = kelvin else { throw TemperatureError.missing }
        guard k.isFinite else { throw TemperatureError.nonFinite }
        guard k >= 0 else { throw TemperatureError.belowAbsoluteZero }
        if let range = allowed, !range.contains(k) {
            throw TemperatureError.outOfRange
        }
        let c = k - 273.15
        let f = c * 1.8 + 32
        guard f.isFinite else { throw TemperatureError.outOfRange }
        return (c, f)
    }
}
