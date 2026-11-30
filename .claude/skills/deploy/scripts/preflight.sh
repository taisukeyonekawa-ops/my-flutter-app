#!/usr/bin/env bash
# リリース前チェック: 依存取得 → コード生成 → 静的解析 → テスト
set -euo pipefail

flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test

echo "preflight OK"
