---
paths:
  - "test/**/*.dart"
  - "lib/**/*.dart"
---

# テストのルール

- 新機能・バグ修正には `test/` 配下にテストを追加する
- テストファイルは `lib/` と同じ階層構造に合わせ、`*_test.dart` と命名する
- Widget テストは `testWidgets` と `ProviderScope` で対象を包む
- Controller (Notifier) は `ProviderContainer` を使って単体テストする
- 生成ファイル (`*.g.dart`, `*.freezed.dart`) はテスト対象にしない
- 完了前に `flutter test` と `flutter analyze` を実行する
