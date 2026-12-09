import SwiftUI

struct ContentView: View {
    @State private var result: RiskResult?
    private let engine = RiskEngine()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    Image(systemName: "shield.lefthalf.filled")
                        .font(.system(size: 72))
                        .foregroundColor(.blue)

                    Text("AI Call Shield")
                        .font(.largeTitle.bold())

                    Text("Режим: Balanced")
                    Text("Автоблокировка выключена")
                        .foregroundColor(.secondary)

                    if let result = result {
                        Text("\(result.score) / 100")
                            .font(.system(size: 48, weight: .bold))
                            .foregroundColor(riskColor(result.level))

                        Text(result.shouldWarn
                             ? "Подозрительная активность"
                             : "Предупреждение не требуется")
                            .font(.headline)

                        ForEach(result.reasons.indices, id: \.self) { index in
                            Text(result.reasons[index])
                                .font(.subheadline)
                        }
                    }

                    Button("Обычная активность") {
                        result = engine.evaluate(
                            RiskInput(
                                callsPerMinute: 2,
                                uniqueNumbers: 2,
                                repeatedCalls: 0,
                                suspiciousNumberCount: 0,
                                trustedNumberCount: 1,
                                unusualActivity: false
                            )
                        )
                    }
                    .buttonStyle(.bordered)

                    Button("Подозрительная активность") {
                        result = engine.evaluate(
                            RiskInput(
                                callsPerMinute: 12,
                                uniqueNumbers: 8,
                                repeatedCalls: 4,
                                suspiciousNumberCount: 3,
                                trustedNumberCount: 0,
                                unusualActivity: true
                            )
                        )
                    }
                    .buttonStyle(.borderedProminent)

                    Text("Симуляция. Реальные звонки не анализируются.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .padding()
            }
            .navigationTitle("Главная")
        }
    }

    private func riskColor(_ level: RiskLevel) -> Color {
        switch level {
        case .low: return .green
        case .medium: return .orange
        case .high: return .red
        }
    }
}
