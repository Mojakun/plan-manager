#!/bin/bash

# プロジェクトパスをClaude Codeのプロジェクトディレクトリ名に変換
# 例: /Users/username/projects/my-app
#  → -Users-username-projects-my-app
# 注: アンダースコアもハイフンに変換される
convert_to_project_dir() {
  local cwd="$1"
  echo "$cwd" | sed 's|/|-|g' | sed 's|_|-|g'
}
