# claude-skills

Claude Code用スキル集（gog CLI / Google Workspace / ECサイト調査）

## 前提条件

- [Claude Code](https://claude.ai/code) がインストール済み
- [gogcli](https://github.com/googleworkspace/go-gcloud-gogcli) がインストール済み（Google Workspace操作に必要）
- gogcliのパス: `/c/Users/<あなたのユーザー名>/scoop/apps/gogcli/current/gog.exe`

## インストール

```bash
git clone https://github.com/fukushimam-sketch/claude-skills.git
cp claude-skills/skills/*.md ~/.claude/skills/
```

これだけでClaude Codeで `/スキル名` が使えるようになります。

---

## スキル一覧

### Google Workspace（gog CLI）

| スキル | コマンド | 概要 |
|--------|----------|------|
| Sheetsを操作する | `/gog-sheets` | スプレッドシートの読み書き・新規作成 |
| Google Docを作成する | `/gdocs-create` | MDファイル→Google Docに変換してアップロード |
| Driveにアップロード | `/gdrive-upload` | ファイルをGoogle Driveにアップロード |
| Driveからファイル取得 | `/gdrive-fetch` | Google DriveのファイルをローカルにDL |
| Driveを検索 | `/gdrive-search` | ファイル名・内容でDriveを検索 |

### ECサイト調査

| スキル | コマンド | 概要 |
|--------|----------|------|
| ECサイト規模調査 | `/ec-research` | hypestat＋IR逆算で月間訪問数・年商を推定 |

---

## 使用例

```bash
# スプレッドシートからデータ取得
/gog-sheets https://docs.google.com/spreadsheets/d/xxxxx タブ名のデータを全部取得して

# Markdownファイル → Google Doc
/gdocs-create report.md "2026年Q1レポート"

# ECサイトの規模を調べる
/ec-research https://www.nitori-net.jp/ec/
/ec-research site-a.com site-b.com site-c.com  # 複数比較
```

---

## 参考ドキュメント

- [ECサイト規模調査マニュアル](https://docs.google.com/document/d/10SYyRA2xq2v9EvzWXRzX143avxVgE1NpCaccwPLzp_g/edit) - 調査手法の詳細解説（ニトリ・タビオの実例付き）
