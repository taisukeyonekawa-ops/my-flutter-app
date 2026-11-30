#!/usr/bin/env bash
# PreToolUse フック: 一括削除 (rm -rf / rm -r) を含む Bash コマンドをブロックする。
# 標準入力にツール呼び出しの JSON が渡される。exit 2 で実行を拒否できる。
input="$(cat)"

if printf '%s' "$input" | grep -Eq 'rm[[:space:]]+(-[a-zA-Z]*[rR][a-zA-Z]*|--recursive)'; then
  echo "ブロック: 再帰削除 (rm -r / rm -rf) は禁止されています。対象を確認し、ユーザーの許可を得てください。" >&2
  exit 2
fi

exit 0
