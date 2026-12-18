import XCTest
@testable import AI_Call_Shield

final class RiskEngineTests: XCTestCase {

    private let engine = RiskEngine()

    func testNormalActivity() {
        let input = RiskInput(
            callsPerMinute: 2,
            uniqueNumbers: 2,
            repeatedCalls: 0,
            suspiciousNumberCount: 0,
            trustedNumberCount: 1,
            unusualActivity: false
        )

        let result = engine.evaluate(input)

        XCTAssertEqual(result.score, 0)
        XCTAssertEqual(result.level, .low)
        XCTAssertFalse(result.shouldWarn)
    }

    func testSingleSuspiciousNumber() {
        let input = RiskInput(
            callsPerMinute: 1,
            uniqueNumbers: 1,
            repeatedCalls: 0,
            suspiciousNumberCount: 1,
            trustedNumberCount: 0,
            unusualActivity: false
        )

        let result = engine.evaluate(input)

        XCTAssertEqual(result.score, 10)
        XCTAssertFalse(result.shouldWarn)
    }

    func testHighRiskActivity() {
        let input = RiskInput(
            callsPerMinute: 12,
            uniqueNumbers: 8,
            repeatedCalls: 4,
            suspiciousNumberCount: 3,
            trustedNumberCount: 0,
            unusualActivity: true
        )

        let result = engine.evaluate(input)

        XCTAssertEqual(result.score, 100)
        XCTAssertEqual(result.level, .high)
        XCTAssertTrue(result.shouldWarn)
    }

    func testSingleSignalDoesNotWarn() {
        let input = RiskInput(
            callsPerMinute: 10,
            uniqueNumbers: 1,
            repeatedCalls: 0,
            suspiciousNumberCount: 0,
            trustedNumberCount: 0,
            unusualActivity: false
        )

        let result = engine.evaluate(input)

        XCTAssertEqual(result.score, 25)
        XCTAssertFalse(result.shouldWarn)
    }
}
