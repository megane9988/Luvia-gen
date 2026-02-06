import Foundation
import Combine

protocol AuthService {
    var isSignedIn: CurrentValueSubject<Bool, Never> { get }
    func signIn(email: String, password: String)
    func signOut()
}

final class MockAuthService: AuthService {
    let isSignedIn = CurrentValueSubject<Bool, Never>(false)

    func signIn(email: String, password: String) {
        // TODO: Firebase Auth へ置き換え
        isSignedIn.send(true)
    }

    func signOut() {
        isSignedIn.send(false)
    }
}
