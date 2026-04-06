#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LIB_DIR="$SCRIPT_DIR/lib"

# ライブラリの読み込み
source "$LIB_DIR/path-converter.sh"
source "$LIB_DIR/plan-finder.sh"
source "$LIB_DIR/plan-display.sh"

# 引数解析
OUTPUT_MODE="text"  # デフォルトはテキスト表示
CWD=""

while [[ $# -gt 0 ]]; do
  case $1 in
    --json)
      OUTPUT_MODE="json"
      shift
      ;;
    *)
      CWD="$1"
      shift
      ;;
  esac
done

# 引数チェック
if [ -z "$CWD" ]; then
  echo "エラー: カレントディレクトリが指定されていません。"
  echo "使用方法: $0 <current-working-directory> [--json]"
  exit 1
fi

# 1. cwdをプロジェクトディレクトリ名に変換
PROJECT_DIR=$(convert_to_project_dir "$CWD")

# 2. セッション履歴ディレクトリを確認
SESSIONS_DIR="$HOME/.claude/projects/$PROJECT_DIR"
if [ ! -d "$SESSIONS_DIR" ]; then
  echo "このディレクトリではまだセッションが作成されていません。"
  exit 0
fi

# 3. セッション履歴からプランを抽出
PLANS_LIST=$(extract_plans_from_sessions "$SESSIONS_DIR")

if [ -z "$PLANS_LIST" ]; then
  echo "このディレクトリで作成されたプランはありません。"
  exit 0
fi

# 4. プラン情報を表示（モードに応じて）
if [ "$OUTPUT_MODE" = "json" ]; then
  output_plans_json "$PLANS_LIST"
else
  display_plans "$PLANS_LIST"
fi
