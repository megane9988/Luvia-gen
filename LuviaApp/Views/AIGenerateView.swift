import SwiftUI

struct AIGenerateView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        VStack(spacing: 16) {
            Text("AI恋人を生成")
                .font(.headline)

            Picker("性格", selection: $appState.aiPersonality) {
                ForEach(AIPersonality.allCases) { p in
                    Text(p.rawValue).tag(p)
                }
            }
            .pickerStyle(.segmented)

            NavigationLink("チャットを始める") {
                ChatView(isAI: true)
            }
            .buttonStyle(.borderedProminent)

            Spacer()
        }
        .padding()
        .navigationTitle("AI恋人")
    }
}

#Preview {
    NavigationStack { AIGenerateView().environmentObject(AppState()) }
}
