import SwiftUI

final class AppState: ObservableObject {
    enum Mode: String, CaseIterable, Identifiable {
        case human = "人の恋"
        case ai = "AI恋人"
        var id: String { rawValue }
    }

    @Published var selectedMode: Mode? = nil
    @Published var profile = UserProfile()
    @Published var aiPersonality: AIPersonality = .sweet
}
