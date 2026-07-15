## 完了

* Flutter（Web）プロジェクトの初期化（パッケージ名 `chatbot`）
* 応答ロジック（あいさつ・計算・時刻/日付・お礼/別れ・サイコロ/おみくじ・相づち：純粋ロジック）
* チャットUI（会話履歴・吹き出し・Enter送信・リセット）
* `flutter analyze` クリア / テスト合格（widget＋応答ロジック）/ Webビルド成功

## メモ
* 外部API不使用。CLAUDEルール（ライブラリ追加しない）に従い、ローカルの
  ルールベース応答bot。
* 起動: `run.bat` をダブルクリック（または `flutter run -d chrome`）
* 主要コード:
  * `lib/main.dart` … 入口・テーマ
  * `lib/bot/responder.dart` … 応答の生成（純粋ロジック）
  * `lib/bot/chat_screen.dart` … チャット画面
* テスト: `test/widget_test.dart` / `test/responder_test.dart`

## 未着手（Phase 4）
* [ ] 本物のAI/LLM連携（要：外部ライブラリ／APIキー。要相談）
* [ ] 応答パターンの拡充・文脈の記憶
* [ ] 音声入力/読み上げ
* [ ] Web版最適化
