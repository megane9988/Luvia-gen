import SwiftUI

struct MatchView: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("マッチしました！")
                .font(.largeTitle.bold())
            Text("チャットを始めよう")
                .foregroundStyle(.secondary)
            NavigationLink("チャットへ") {
                ChatView(isAI: false)
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .navigationTitle("マッチ")
    }
}

#Preview {
    NavigationStack { MatchView() }
}
