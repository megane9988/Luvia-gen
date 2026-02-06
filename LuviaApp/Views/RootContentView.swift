import SwiftUI

struct RootContentView: View {
    @StateObject private var appState = AppState()

    var body: some View {
        NavigationStack {
            OnboardingView()
                .environmentObject(appState)
        }
    }
}

#Preview {
    RootContentView()
}
