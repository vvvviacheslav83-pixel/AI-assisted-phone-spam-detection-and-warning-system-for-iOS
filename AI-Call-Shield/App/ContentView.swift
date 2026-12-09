import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Image(systemName: "shield.lefthalf.filled")
                    .font(.system(size: 80))
                    .foregroundColor(.blue)

                Text("AI Call Shield")
                    .font(.largeTitle.bold())

                Text("Защита от телефонного флуда")
                    .foregroundColor(.secondary)

                VStack(alignment: .leading, spacing: 12) {
                    Label("Чувствительность: Balanced",
                          systemImage: "slider.horizontal.3")

                    Label("Реакция: Warning",
                          systemImage: "bell")

                    Label("Автоблокировка выключена",
                          systemImage: "phone")

                    Label("Защита пока не подключена",
                          systemImage: "info.circle")
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.secondary.opacity(0.1))
                .cornerRadius(16)

                Text("Development prototype")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .padding()
            .navigationTitle("Главная")
        }
    }
}
