#!/bin/bash

# セッション履歴から.claude/plans/<plan-name>.mdのパターンを検索し、
# プラン名のリストを返す（重複なし、ソート済み）
extract_plans_from_sessions() {
  local sessions_dir="$1"
  local plans_list=""

  # 全.jsonlファイルからプラン参照を抽出
  for session_file in "$sessions_dir"/*.jsonl; do
    [ -f "$session_file" ] || continue

    # 相対パス: .claude/plans/*.md のパターンを抽出
    local plans_relative=$(grep -o '\.claude/plans/[a-zA-Z0-9_-]*\.md' "$session_file" 2>/dev/null || true)

    # 絶対パス: /Users/username/.claude/plans/*.md のパターンを抽出
    # ホームディレクトリ配下の.claude/plansに限定
    local plans_absolute=$(grep -oE "$HOME/\.claude/plans/[a-zA-Z0-9_-]*\.md" "$session_file" 2>/dev/null || true)

    if [ -n "$plans_relative" ]; then
      plans_list="$plans_list$plans_relative"$'\n'
    fi

    if [ -n "$plans_absolute" ]; then
      plans_list="$plans_list$plans_absolute"$'\n'
    fi
  done

  # 重複削除、.mdとパスを除去、ソート
  echo "$plans_list" | \
    grep -v '^$' | \
    sed 's|^.*/\.claude/plans/||g' | \
    sed 's|^\.claude/plans/||g' | \
    sed 's|\.md$||g' | \
    sort -u
}

# プランファイルからタイトルと作成日時を取得
# 出力形式: "タイトル|YYYY-MM-DD"
get_plan_info() {
  local plan_name="$1"
  local plan_file="$HOME/.claude/plans/$plan_name.md"

  if [ ! -f "$plan_file" ]; then
    echo "（ファイルが見つかりません）|---"
    return
  fi

  # タイトル（1行目の#を除去）
  local title=$(head -n 1 "$plan_file" | sed 's/^# //')

  # 作成日時（ファイルのmtime）
  local created_date=$(stat -f "%Sm" -t "%Y-%m-%d" "$plan_file" 2>/dev/null)

  echo "$title|$created_date"
}
