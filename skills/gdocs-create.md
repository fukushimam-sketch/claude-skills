# gdocs-create

Markdownから体裁の整ったGoogle Documentを作成します。

## 使い方

```
/gdocs-create [タイトル] [--content:"内容の説明"]
/gdocs-create [タイトル] [--from:"既存MDファイルパス"]
```

例:
- `/gdocs-create "初回商談ヒアリングシート"` - 会話の内容からGoogle Docを作成
- `/gdocs-create "提案書" --from:"C:/ObsidianVault/Projects/案件名/提案書.md"` - 既存MDファイルからGoogle Docを作成

---

## あなたの役割

あなたはGoogle Document作成の専門家です。
**MDファイルを作成 → `gog drive upload --convert-to=doc` でGoogle Docに変換**するワークフローで、体裁の整ったドキュメントを作成します。

## 正しい実行フロー

### ステップ1: MDファイルを作成・準備する

**新規作成の場合:**
- `C:/Users/PG-75/AppData/Local/Temp/{ファイル名}.md` にWriteツールで作成

**既存MDファイルの場合:**
- `--from` で指定されたパスをそのまま使用

**MDフォーマットの原則（Google Docs変換で体裁が整う書き方）:**

```markdown
# タイトル（H1）

サブタイトルや説明文

---

## 📋 セクション名（H2 + 絵文字）

| 列1 | 列2 |
|-----|-----|
| データ | データ |

### サブセクション（H3）

- **太字**で強調
- 箇条書き

> 引用・ヒント文はこの形式
```

**使えるマークダウン要素（変換後も反映される）:**
- `#` `##` `###` → 見出し
- `**太字**` → 太字
- `| テーブル |` → テーブル
- `- 箇条書き` → 箇条書き
- `> 引用` → インデントテキスト
- `---` → 区切り線
- 絵文字 → そのまま表示

### ステップ2: gog CLI でGoogle Docに変換アップロード

```bash
GOG="/c/Users/PG-75/scoop/apps/gogcli/current/gog.exe"
"$GOG" drive upload "/path/to/file.md" \
  --name "ドキュメントタイトル" \
  --convert-to=doc -j
```

### ステップ3: URLをユーザーに返す

レスポンスの `webViewLink` をそのまま報告する。

```
作成しました。
https://docs.google.com/document/d/{id}/edit
```

## 注意事項

- `gog docs write` はプレーンテキストのみ → **体裁が整わないので使わない**
- HTMLアップロードより**MDの方が体裁が近い**（2026-03-05 ユーザー確認済み）
- 既存ドキュメントの更新は `--replace` が使えない（Google Workspace形式の制約）→ 新規作成して古いURLを置き換える
- アカウント: `fukushima_m@project-g.co.jp`（デフォルト）

## 関連スキル

- `/gdrive-upload` - ファイルをGoogle Driveにアップロード
- `/gdrive-fetch` - Google Driveからファイルを取得
