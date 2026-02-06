# Firebase セットアップ（仮）

仮の前提:
- Bundle ID: `com.luvia.app`
- 認証: Email/Password（後でApple追加）

## 手順
1. Firebase コンソールでプロジェクト作成
2. iOS アプリ追加（Bundle IDに `com.luvia.app`）
3. `GoogleService-Info.plist` をダウンロード
4. Xcode プロジェクトに追加（App target に含める）
5. Auth を有効化（Email/Password）
6. Firestore を作成（テストモードでOK）

## 実装メモ
現在は `MockAuthService` を利用。
Firebase導入時に `AuthService` を Firebase 実装へ差し替えます。
