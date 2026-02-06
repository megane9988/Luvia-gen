import SwiftUI

struct AuthView: View {
    @ObservedObject var viewModel: AuthViewModel

    var body: some View {
        VStack(spacing: 16) {
            Text("ログイン")
                .font(.title.bold())

            TextField("Email", text: $viewModel.email)
                .textFieldStyle(.roundedBorder)
                .textInputAutocapitalization(.never)
                .keyboardType(.emailAddress)

            SecureField("Password", text: $viewModel.password)
                .textFieldStyle(.roundedBorder)

            Button("サインイン") {
                viewModel.signIn()
            }
            .buttonStyle(.borderedProminent)

            Text("※ 現在はモック認証。Firebase Auth 追加予定")
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}

#Preview {
    AuthView(viewModel: AuthViewModel())
}
