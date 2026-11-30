# my_flutter_app

Flutter アプリ。状態管理は Riverpod、画面遷移は go_router、不変モデルは freezed を使用。

## ディレクトリ構成（feature-first）

```
lib/
  main.dart
  app/                       # アプリ全体 (app.dart, router.dart)
  features/<feature>/
    presentation/            # Widget / 画面
    application/             # Controller (Riverpod Notifier)
    domain/                  # モデル (freezed)
docs/requirements.md         # 要件定義
test/                        # テスト
```

## よく使うコマンド

```bash
flutter pub get                                                  # 依存取得
dart run build_runner build --delete-conflicting-outputs         # コード生成
flutter analyze                                                  # 静的解析
flutter test                                                     # テスト
```

## 開発ルール

- `*.g.dart` / `*.freezed.dart` は生成物。直接編集せず `build_runner` で再生成する
- 状態管理は `riverpod_annotation` (`@riverpod`) を使う
- ルーティングは `lib/app/router.dart` に集約する
- 変更後は `flutter analyze` と `flutter test` を通してから完了とする
- 要件は `docs/requirements.md` を参照する

## 詳細ルール

トピック別のルールは `.claude/rules/` を参照。個人用の指示は `CLAUDE.local.md`（Git管理外）に書く。
