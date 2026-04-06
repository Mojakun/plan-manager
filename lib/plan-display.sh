#!/bin/bash

# plan-finder.shのget_plan_infoを使用するため、ソース読み込みが必要
# （メインスクリプトで行われる想定）

# プラン一覧を整形して表示
display_plans() {
  local plans_list="$1"
  local count=$(echo "$plans_list" | wc -l | xargs)

  echo "このディレクトリで作成されたプラン (${count}件):"
  echo ""

  local index=1
  while IFS= read -r plan_name; do
    local info=$(get_plan_info "$plan_name")
    local title=$(echo "$info" | cut -d'|' -f1)
    local date=$(echo "$info" | cut -d'|' -f2)

    echo "$index. $plan_name ($date)"
    echo "   $title"
    echo ""

    index=$((index + 1))
  done <<< "$plans_list"
}

# プラン一覧をJSON配列で出力（Claudeのページング処理用）
output_plans_json() {
  local plans_list="$1"

  echo "["
  local first=true

  while IFS= read -r plan_name; do
    [ -z "$plan_name" ] && continue

    local info=$(get_plan_info "$plan_name")
    local title=$(echo "$info" | cut -d'|' -f1)
    local date=$(echo "$info" | cut -d'|' -f2)

    # JSON要素を出力
    if [ "$first" = true ]; then
      first=false
    else
      echo ","
    fi

    # JSONエスケープ（ダブルクォート、バックスラッシュ）
    title=$(echo "$title" | sed 's/\\/\\\\/g' | sed 's/"/\\"/g')

    echo -n "  {\"name\":\"$plan_name\",\"title\":\"$title\",\"date\":\"$date\"}"
  done <<< "$plans_list"

  echo ""
  echo "]"
}
