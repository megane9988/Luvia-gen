import SwiftUI

struct PaywallView: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("Luvia プレミアム")
                .font(.title.bold())
            Text("月額 980円でAI会話無制限")
            Button("サブスク登録") {
                // StoreKit 2 実装予定
            }
            .buttonStyle(.borderedProminent)

            Text("追加課金: 声・演出・デートイベント")
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .padding()
        .navigationTitle("課金")
    }
}

#Preview {
    NavigationStack { PaywallView() }
}
