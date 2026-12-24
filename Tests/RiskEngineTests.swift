import XCTest
@testable import AI_Call_Shield

final class RiskEngineTests: XCTestCase {

    private let engine = RiskEngine()

    private func check(
        calls: Int = 0,
        unique: Int = 0,
        repeated: Int = 0,
        suspicious: Int = 0,
        trusted: Int = 0,
        unusual: Bool = false,
        score: Int,
        level: RiskLevel,
        warning: Bool,
        file: StaticString = #filePath,
        line: UInt = #line
    ) {
        let input = RiskInput(
            callsPerMinute: calls,
            uniqueNumbers: unique,
            repeatedCalls: repeated,
            suspiciousNumberCount: suspicious,
            trustedNumberCount: trusted,
            unusualActivity: unusual
        )

        let result = engine.evaluate(input)

        XCTAssertEqual(result.score, score,
                       file: file, line: line)
        XCTAssertEqual(result.level, level,
                       file: file, line: line)
        XCTAssertEqual(result.shouldWarn, warning,
                       file: file, line: line)
    }

    func test01EmptyActivity() {
        check(score: 0, level: .low,
              warning: false)
    }

    func test02NormalActivity() {
        check(calls: 2, unique: 2, trusted: 1,
              score: 0, level: .low,
              warning: false)
    }

    func test03SingleSuspiciousNumber() {
        check(calls: 1, unique: 1, suspicious: 1,
              score: 10, level: .low,
              warning: false)
    }

    func test04HighRiskActivity() {
        check(calls: 12, unique: 8, repeated: 4,
              suspicious: 3, unusual: true,
              score: 100, level: .high,
              warning: true)
    }

    func test05SingleSignalDoesNotWarn() {
        check(calls: 10, unique: 1,
              score: 25, level: .low,
              warning: false)
    }

    func test06FrequencyBelowThreshold() {
        check(calls: 5, unique: 1,
              score: 0, level: .low,
              warning: false)
    }

    func test07MediumFrequency() {
        check(calls: 6, unique: 1,
              score: 12, level: .low,
              warning: false)
    }

    func test08FrequencyNine() {
        check(calls: 9, unique: 1,
              score: 12, level: .low,
              warning: false)
    }

    func test09UniqueNumbersFour() {
        check(calls: 4, unique: 4,
              score: 10, level: .low,
              warning: false)
    }

    func test10UniqueNumbersSix() {
        check(calls: 6, unique: 6,
              score: 32, level: .medium,
              warning: true)
    }

    func test11RepeatedCallsBelowThreshold() {
        check(calls: 3, unique: 1, repeated: 2,
              score: 0, level: .low,
              warning: false)
    }

    func test12RepeatedCallsThreshold() {
        check(calls: 4, unique: 1, repeated: 3,
              score: 15, level: .low,
              warning: false)
    }

    func test13TwoSuspiciousNumbers() {
        check(calls: 2, unique: 2, suspicious: 2,
              score: 10, level: .low,
              warning: false)
    }

    func test14ThreeSuspiciousNumbers() {
        check(calls: 3, unique: 3, suspicious: 3,
              score: 20, level: .low,
              warning: false)
    }

    func test15UnusualActivityOnly() {
        check(calls: 1, unique: 1, unusual: true,
              score: 20, level: .low,
              warning: false)
    }

    func test16WarningThreshold() {
        check(calls: 4, unique: 4, unusual: true,
              score: 30, level: .medium,
              warning: true)
    }

    func test17BelowWarningThreshold() {
        check(calls: 6, unique: 4,
              score: 22, level: .low,
              warning: false)
    }

    func test18HighRiskThreshold() {
        check(calls: 10, unique: 6, repeated: 4,
              score: 60, level: .high,
              warning: true)
    }

    func test19TrustedContactOnly() {
        check(calls: 1, unique: 1, trusted: 1,
              score: 0, level: .low,
              warning: false)
    }

    func test20TrustedContactWithSingleSignal() {
        check(calls: 10, unique: 1, trusted: 1,
              score: 25, level: .low,
              warning: false)
    }
}
