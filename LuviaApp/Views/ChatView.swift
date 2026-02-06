import SwiftUI

struct ChatView: View {
    let isAI: Bool
    @State private var text: String = ""
    @State private var messages: [String] = ["はじめまして！"]

    var body: some View {
        VStack {
            List(messages, id: \.self) { msg in
                Text(msg)
            }

            HStack {
                TextField("メッセージを入力", text: $text)
                    .textFieldStyle(.roundedBorder)
                Button("送信") {
                    guard !text.isEmpty else { return }
                    messages.append(text)
                    text = ""
                }
            }
            .padding()
        }
        .navigationTitle(isAI ? "AIチャット" : "チャット")
        .toolbar {
            NavigationLink("課金") { PaywallView() }
        }
    }
}

#Preview {
    NavigationStack { ChatView(isAI: true) }
}
