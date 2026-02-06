import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        VStack(spacing: 24) {
            Text("Luvia")
                .font(.largeTitle.bold())
            Text("人とも、AIとも、恋のはじまりを。")
                .font(.headline)
                .multilineTextAlignment(.center)

            VStack(spacing: 12) {
                ForEach(AppState.Mode.allCases) { mode in
                    NavigationLink(value: mode) {
                        Text(mode.rawValue)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue.opacity(0.1))
                            .cornerRadius(12)
                    }
                }
            }
            .padding(.top, 8)
        }
        .padding()
        .navigationDestination(for: AppState.Mode.self) { mode in
            ProfileView(mode: mode)
        }
    }
}

#Preview {
    NavigationStack { OnboardingView().environmentObject(AppState()) }
}
