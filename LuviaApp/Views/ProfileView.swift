import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var appState: AppState
    let mode: AppState.Mode

    var body: some View {
        Form {
            Section(header: Text("プロフィール")) {
                TextField("ニックネーム", text: $appState.profile.nickname)
                Stepper(value: $appState.profile.age, in: 18...99) {
                    Text("年齢: \(appState.profile.age)")
                }
                TextField("一言", text: $appState.profile.bio)
            }

            Section {
                NavigationLink {
                    if mode == .human {
                        HumanSwipeView()
                    } else {
                        AIGenerateView()
                    }
                } label: {
                    Text("次へ")
                }
            }
        }
        .navigationTitle("プロフィール")
    }
}

#Preview {
    NavigationStack { ProfileView(mode: .human).environmentObject(AppState()) }
}
