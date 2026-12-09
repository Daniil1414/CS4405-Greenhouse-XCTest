import XCTest
@testable import Greenhouse

final class TemperatureConverterTests: XCTestCase {
    private let tolerance = 0.000001
    private let sensorRange = 250.0...350.0

    func testStandardConversions() throws {
        let cases: [(Double, Double, Double)] = [
            (273.15, 0, 32), (293.15, 20, 68),
            (300, 26.85, 80.33), (310.15, 37, 98.6),
            (263.15, -10, 14), (373.15, 100, 212)
        ]
        for (k, c, f) in cases {
            let t = try TemperatureConverter.convert(k)
            XCTAssertEqual(t.celsius, c, accuracy: tolerance)
            XCTAssertEqual(t.fahrenheit, f, accuracy: tolerance)
        }
    }

    func testConversionConsistency() throws {
        for k in [263.15, 273.15, 300, 310.15] {
            let t = try TemperatureConverter.convert(k)
            XCTAssertEqual((t.fahrenheit - 32) / 1.8,
                           t.celsius, accuracy: tolerance)
        }
    }

    func testAbsoluteZero() throws {
        let t = try TemperatureConverter.convert(0)
        XCTAssertEqual(t.celsius, -273.15, accuracy: tolerance)
        XCTAssertEqual(t.fahrenheit, -459.67, accuracy: tolerance)
    }

    func testMissingReading() {
        assertError(nil, .missing)
    }

    func testBelowAbsoluteZero() {
        assertError(-0.01, .belowAbsoluteZero)
        assertError(-50, .belowAbsoluteZero)
    }

    func testNonFiniteReadings() {
        for k in [Double.nan, .infinity, -.infinity] {
            assertError(k, .nonFinite)
        }
        assertError(.greatestFiniteMagnitude, .outOfRange)
    }

    func testSensorRange() throws {
        for k in [250.0, 300.0, 350.0] {
            let t = try TemperatureConverter.convert(k, allowed: sensorRange)
            XCTAssertEqual(t.celsius, k - 273.15, accuracy: tolerance)
        }
        for k in [0, 249.99, 350.01, 500] {
            assertError(k, .outOfRange, allowed: sensorRange)
        }
    }

    private func assertError(_ k: Double?, _ expected: TemperatureError,
        allowed: ClosedRange<Double>? = nil,
        file: StaticString = #filePath, line: UInt = #line) {
        XCTAssertThrowsError(try TemperatureConverter.convert(k,
            allowed: allowed), file: file, line: line) { error in
            XCTAssertEqual(error as? TemperatureError, expected,
                           file: file, line: line)
        }
    }
}
