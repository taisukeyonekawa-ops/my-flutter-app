---
name: deploy
description: Flutter アプリをビルド前チェックしてリリース準備する。「デプロイ」「リリース準備」を依頼されたときに使う。
---

# deploy スキル

⚠️ 本番に影響する操作を含むため、各ステップの前にユーザーへ確認する。

## 手順

1. `scripts/preflight.sh` を実行して解析・テストが通ることを確認する
2. `pubspec.yaml` の `version` を確認し、必要ならユーザーと相談して更新する
3. ビルドコマンドを提示する（実行前に必ず確認）
   - Android: `flutter build appbundle --release`
   - iOS: `flutter build ipa --release`
4. ストアへのアップロードは自動実行せず、手順だけ案内する
