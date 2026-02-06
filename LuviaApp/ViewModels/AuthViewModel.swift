import Foundation
import Combine

final class AuthViewModel: ObservableObject {
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var isSignedIn: Bool = false

    private let auth: AuthService
    private var cancellables = Set<AnyCancellable>()

    init(auth: AuthService = MockAuthService()) {
        self.auth = auth
        auth.isSignedIn
            .receive(on: DispatchQueue.main)
            .assign(to: &$isSignedIn)
    }

    func signIn() {
        auth.signIn(email: email, password: password)
    }

    func signOut() {
        auth.signOut()
    }
}
