# Plan Manager

Claude Codeで作成したプランを一覧表示し、詳細確認や実装の続行ができるカスタムスキルです。

## 機能

- 📋 **プラン一覧表示**: 現在のディレクトリで作成されたプランを一覧表示
- 📄 **詳細表示**: プランの全文を表示（要約なし）
- 🔄 **ページング**: 4件以上のプランがある場合、3件ずつ表示
- 🚀 **実装の続行**: プラン表示後、すぐに実装を開始可能
- 📝 **計画の続き**: プランモードで既存プランの続きを計画
- 🔍 **プロジェクト単位**: プロジェクトごとにプランを管理

## インストール

### 1. リポジトリのクローン

```bash
cd ~/.claude/skills
git clone https://github.com/YOUR_USERNAME/plan-manager.git
```

### 2. 実行権限の付与

```bash
chmod +x ~/.claude/skills/plan-manager/plan-manager.sh
chmod +x ~/.claude/skills/plan-manager/lib/*.sh
```

### 3. 動作確認

```bash
# プロジェクトディレクトリで実行
cd /path/to/your/project
claude
```

Claude Code内で `/plan-manager` コマンドを実行してください。

## 使い方

### 基本的な使い方

1. プロジェクトディレクトリでClaude Codeを起動
2. `/plan-manager` コマンドを実行
3. プラン一覧から選択
4. プラン内容を確認
5. アクションを選択：
   - **実装を開始**: プランに基づいて実装を開始
   - **計画の続きを作成**: プランモードで続きを計画
   - **プラン一覧に戻る**: 別のプランを選択

### コマンド

```
/plan-manager
```

引数なしで実行すると、現在のディレクトリで作成されたプランの一覧が表示されます。

## 仕組み

### プラン保存場所

- **共通ディレクトリ**: `~/.claude/plan-manager/` に全プロジェクトのプランが保存
- **セッション履歴**: `~/.claude/projects/<project-dir>/` にプラン参照が記録
- **プロジェクト識別**: パスのスラッシュをハイフンに変換
  - 例: `/Users/name/project` → `-Users-name-project`

### プラン検出

1. カレントディレクトリからプロジェクトディレクトリ名を生成
2. セッション履歴（`.jsonl`ファイル）からプラン参照を抽出
3. プランファイルの存在を確認して一覧表示

### ページング

- 1ページ3件で表示
- 4件以上ある場合、「次の3件を表示」オプションが表示
- 戻る機能は未実装（前方向のみ）

## ディレクトリ構造

```
plan-manager/
├── README.md              # このファイル
├── SKILL.md              # Claude向けインストラクション
├── plan-manager.sh        # メインスクリプト
└── lib/
    ├── path-converter.sh # プロジェクトパス変換
    ├── plan-finder.sh    # プラン検索・抽出
    └── plan-display.sh   # プラン情報表示
```

## トラブルシューティング

### プランが表示されない

- セッション履歴にプラン参照が記録されているか確認
- プランファイルが `~/.claude/plan-manager/` に存在するか確認

```bash
ls -la ~/.claude/plan-manager/
```

### スクリプトが実行できない

実行権限を確認：

```bash
chmod +x ~/.claude/skills/plan-manager/plan-manager.sh
chmod +x ~/.claude/skills/plan-manager/lib/*.sh
```

### プラン名に大文字・数字が含まれる場合

本スキルは `[a-zA-Z0-9_-]` のパターンに対応しています。それ以外の文字が含まれる場合は検出されません。

## 開発

### ローカルでの開発

```bash
# 開発用ディレクトリで作業
cd ~/Documents/claude_code_skills/plan-manager

# 変更をテスト
cp -r . ~/.claude/skills/plan-manager/

# Claude Codeで動作確認
cd /path/to/test/project
claude
# → /plan-manager を実行
```

### デバッグ

スクリプトを直接実行して出力を確認：

```bash
# JSON出力の確認
bash ~/.claude/skills/plan-manager/plan-manager.sh "$(pwd)" --json

# テキスト出力の確認
bash ~/.claude/skills/plan-manager/plan-manager.sh "$(pwd)"
```

## 貢献

プルリクエストやIssueの報告を歓迎します！

1. Fork this repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## ライセンス

MIT License

## 作者

Created by [@YOUR_USERNAME](https://github.com/YOUR_USERNAME)

## 関連リンク

- [Claude Code](https://claude.com/claude-code)
- [Claude Code Documentation](https://docs.anthropic.com/claude-code)
