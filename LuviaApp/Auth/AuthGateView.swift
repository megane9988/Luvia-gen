import SwiftUI

struct AuthGateView: View {
    @StateObject private var authVM = AuthViewModel()

    var body: some View {
        NavigationStack {
            if authVM.isSignedIn {
                OnboardingView()
                    .environmentObject(AppState())
                    .toolbar {
                        Button("ログアウト") {
                            authVM.signOut()
                        }
                    }
            } else {
                AuthView(viewModel: authVM)
            }
        }
    }
}

#Preview {
    AuthGateView()
}
