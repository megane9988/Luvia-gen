# Luvia

「人とも、AIとも、恋のはじまりを。」

## MVP概要
- 人×人の恋活（ランダム表示・いいね・マッチ通知）
- AI恋人（性格選択・会話継続）
- サブスク課金（AI会話制限解除）

## 画面（MVP 7画面）
1. オンボーディング（人の恋 / AI恋人 選択）
2. プロフィール作成（ニックネーム・年齢・一言）
3. 人の恋：スワイプ（いいね / スキップ）
4. AI恋人：生成画面（性格選択）
5. チャット（人 / AI 共通UI）
6. マッチ画面（通知：人のみ）
7. 課金画面（サブスク案内）

## 技術
- iOS / SwiftUI
- Firebase (Auth / Firestore / Functions)
- StoreKit 2
- AI: OpenAI or Claude API
- 通知: FCM

## 開発メモ
- `LuviaApp/` にSwiftUIの初期UI実装を配置
- Firebase連携・課金は段階的に追加

