import Foundation

enum RiskLevel: String {
    case low
    case medium
    case high
}

struct RiskInput {
    let callsPerMinute: Int
    let uniqueNumbers: Int
    let repeatedCalls: Int
    let suspiciousNumberCount: Int
    let trustedNumberCount: Int
    let unusualActivity: Bool
}

struct RiskResult {
    let score: Int
    let level: RiskLevel
    let shouldWarn: Bool
    let reasons: [String]
}

struct RiskEngine {
    func evaluate(_ input: RiskInput) -> RiskResult {
        var score = 0
        var reasons: [String] = []

        if input.callsPerMinute >= 10 {
            score += 25
            reasons.append("Высокая частота звонков")
        } else if input.callsPerMinute >= 6 {
            score += 12
            reasons.append("Повышенная частота звонков")
        }

        if input.uniqueNumbers >= 6 {
            score += 20
            reasons.append("Много разных номеров")
        } else if input.uniqueNumbers >= 4 {
            score += 10
            reasons.append("Несколько разных номеров")
        }

        if input.repeatedCalls >= 3 {
            score += 15
            reasons.append("Повторяющиеся звонки")
        }

        if input.suspiciousNumberCount >= 3 {
            score += 20
            reasons.append("Подозрительные номера")
        } else if input.suspiciousNumberCount >= 1 {
            score += 10
            reasons.append("Известный подозрительный номер")
        }

        if input.unusualActivity {
            score += 20
            reasons.append("Необычная активность")
        }

        if input.trustedNumberCount > 0 {
            reasons.append("Присутствуют доверенные номера")
        }

        let signalCount = reasons.count -
            (input.trustedNumberCount > 0 ? 1 : 0)

        let shouldWarn = score >= 30 && signalCount >= 2

        score = min(100, max(0, score))

        if !shouldWarn {
            score = min(score, 29)
        }

        let level: RiskLevel

        if score >= 60 {
            level = .high
        } else if score >= 30 {
            level = .medium
        } else {
            level = .low
        }

        return RiskResult(
            score: score,
            level: level,
            shouldWarn: shouldWarn,
            reasons: reasons
        )
    }
}
