# Greenhouse temperature conversion — XCTest

Swift package for CS 4405 Unit 4. Converts Kelvin readings to Celsius and Fahrenheit and validates missing, non-finite, negative and out-of-range values.

## Run the tests

Requires Swift 5.9 or later. Open `Package.swift` in Xcode and choose Product > Test (Command-U), or run from the repository root:

```sh
swift test
```

On Swift 6.2.1 the XCTest-only run can also be reproduced with `swift test --disable-swift-testing`.

## Contents

- `Sources/Greenhouse/TemperatureConverter.swift`: conversion and validation logic.
- `Tests/GreenhouseTests/TemperatureConverterTests.swift`: seven XCTest methods covering standard conversions, consistency, absolute zero, missing data, negative values, non-finite values and range validation.
- Test execution evidence: terminal screenshots are included in the accompanying assignment document. The Linux Swift 6.2.1 run passed all seven XCTest methods with zero failures.

The 250–350 K sensor acceptance range is an illustrative configuration, not a universal greenhouse operating standard. Temporal anomaly detection within the permitted range is outside the scope of this package.

Development and test execution were assisted by ChatGPT.
