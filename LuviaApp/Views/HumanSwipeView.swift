import SwiftUI

struct HumanSwipeView: View {
    @State private var index: Int = 0
    private let samples = [
        "さくら, 24, 音楽が好き",
        "れん, 27, 旅行が趣味",
        "みお, 22, カフェ巡り"
    ]

    var body: some View {
        VStack(spacing: 24) {
            Text("今日のおすすめ")
                .font(.headline)

            RoundedRectangle(cornerRadius: 16)
                .fill(Color.pink.opacity(0.1))
                .overlay(
                    Text(samples[index % samples.count])
                        .padding()
                )
                .frame(height: 220)

            HStack(spacing: 20) {
                Button("スキップ") { index += 1 }
                    .buttonStyle(.bordered)
                NavigationLink("いいね") {
                    MatchView()
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .padding()
        .navigationTitle("人の恋")
    }
}

#Preview {
    NavigationStack { HumanSwipeView() }
}
