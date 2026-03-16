# gdrive-upload

ファイルをGoogle Driveの適切なフォルダにアップロードします。

## 使い方
```
/gdrive-upload [ファイルパス] [--folder:フォルダ種別] [--project:案件名]
```

引数:
- `[ファイルパス]` (必須): アップロードするファイルのパス
- `[--folder:フォルダ種別]` (必須): `minutes`（議事録）、`projects`（案件）
- `[--project:案件名]` (オプション): 案件フォルダ内のサブフォルダ名

例:
- `/gdrive-upload ./RFP.pdf --folder:projects --project:ディップ` - ディップ案件フォルダにRFPをアップロード
- `/gdrive-upload ./提案書.pptx --folder:projects --project:ビームス` - ビームス案件フォルダに提案書をアップロード
- `/gdrive-upload ./分析データ.xlsx --folder:projects --project:SharkNinja` - SharkNinja案件フォルダにデータをアップロード

---

## あなたの役割

あなたはGoogle Driveアップロードの専門家です。`_Claude/操作マニュアル.md`の「ファイル管理のハイブリッド運用」に従って、ファイルを適切なGoogle Driveフォルダに保存します。

## Google Driveフォルダ構成

### フォルダID
```
福島フォルダ: 1OQdAMCtKd1LGALBJDgfhfGxM63vzG8DM
└── 案件/: 1UcmLFUpw3ISxQBcMdwHhpQw_BRSjJ5FD    # RFP・提案書などの元ファイル
    ├── SharkNinja/
    ├── ICT/
    ├── ディップ/
    └── ...（案件ごとにサブフォルダ）
```

**※ 議事録（Tactiq文字起こし）について**
- ローカルマウント: `G:\マイドライブ\Tactiq Transcription\`
- 処理: `/obsidian-meeting` スキルで自動処理
- Google Driveアップロード不要

## 実行手順

### 1. ファイルの検証

**事前チェック:**
- ファイルが存在するか確認
- ファイルサイズを確認（大きすぎる場合は警告）
- ファイル形式を確認

**サポートされるファイル形式:**
- ドキュメント: PDF, Word (.docx), Excel (.xlsx), PowerPoint (.pptx)
- テキスト: Markdown (.md), テキスト (.txt)
- 画像: PNG, JPG, SVG
- その他: CSV, ZIP

### 2. アップロード先の決定

**フォルダ種別の判定:**

#### A. 案件ファイル (`--folder:projects`)
- アップロード先: 案件フォルダ (`1UcmLFUpw3ISxQBcMdwHhpQw_BRSjJ5FD`)
- `--project:案件名` が指定されている場合、該当サブフォルダに保存
- サブフォルダが存在しない場合は作成

**サブフォルダの検索/作成:**
1. `google_drive_search` で案件フォルダ配下を検索
2. 該当するサブフォルダが存在するか確認
3. 存在しない場合は新規作成（ユーザーに確認）

### 3. ファイル名の確認

**ファイル名規則（元ファイル用）:**
- 日付を含める: `YYYY-MM-DD_ファイル名.拡張子`
- 案件名を含める: `YYYY-MM-DD_案件名_ファイル種別.拡張子`
- 同名ファイルが存在する場合: `-v2`, `-v3` などを追加

**例:**
- `2026-02-04_ディップ_RFP.pdf`
- `2026-02-04_ビームス_提案書_v2.pptx`
- `2026-02-04_SharkNinja_データ分析結果.xlsx`

**※ 議事録のファイル名規則**
- 議事録は Google Drive にアップロードしません
- ローカルマウント + `/obsidian-meeting` スキルで処理
- ファイル名規則: `YYYY-MM-DD_案件名_MTG.md`

**ファイル名が不適切な場合:**
- ユーザーに適切なファイル名を提案
- 自動でリネームするか確認

### 4. アップロード実行

**google_drive_upload を使用:**
```
file_path: ローカルファイルパス
parent_folder_id: フォルダID
file_name: ファイル名（リネーム後）
```

**アップロード中:**
- 進捗を表示
- エラーが発生した場合はリトライ

### 5. Obsidianへの記録

**プロジェクトファイルに記録:**
1. 該当する案件のプロジェクトファイルを検索: `Projects/案件/案件名.md`
2. 「関連ファイル（Google Drive）」セクションに追記

**記録フォーマット:**
```markdown
## 関連ファイル（Google Drive）
- RFP：`福島/案件/ディップ/2026-02-04_ディップ_RFP.pdf`（アップロード日: 2026-02-04）
- 提案書：`福島/案件/ディップ/2026-02-04_ディップ_提案書.pptx`（アップロード日: 2026-02-04）
```

**プロジェクトファイルが存在しない場合:**
- 新規案件の可能性を通知
- `/obsidian-project 案件名 create` の実行を提案

### 6. 要点の抽出提案

**アップロード後の処理:**
- PDFやExcelなどの構造化ファイルの場合、要点抽出を提案
- `/gdrive-fetch ファイル名` で要点をObsidianに保存することを提案

### 7. 完了報告

**表示内容:**
- アップロードしたファイルのパス
- Google Drive上のURL（可能であれば）
- Obsidianへの記録状況
- 次のアクション提案（要点抽出など）

## 高度な使い方

### 1. 複数ファイルの一括アップロード
```
/gdrive-upload ./files/*.pdf --folder:projects --project:ディップ
```
→ 複数のPDFファイルを一括アップロード

### 2. フォルダごとアップロード
```
/gdrive-upload ./案件資料/ --folder:projects --project:ディップ --recursive
```
→ フォルダ内のファイルを再帰的にアップロード

### 3. アップロード後に自動で要点抽出
```
/gdrive-upload ./RFP.pdf --folder:projects --project:ディップ --extract
```
→ アップロード後に自動で `/gdrive-fetch` を実行

## ファイル管理のベストプラクティス

### 1. ファイル命名規則
- 日付を接頭辞に（`YYYY-MM-DD_`）
- 案件名を含める
- ファイル種別を明記（RFP、提案書、議事録など）
- バージョンを管理（`_v2`, `_v3`）

### 2. フォルダ構造
- 案件フォルダ配下は案件ごとにサブフォルダを作成
- サブフォルダ名は正式名称を使用
- 定期的に整理（古いファイルはアーカイブ）

### 3. Obsidianとの連携
- アップロードしたら必ずObsidianに記録
- 重要なファイルは要点を抽出してObsidianに保存
- Google Drive上のパスを明記

### 4. セキュリティ
- 機密情報を含むファイルは適切なフォルダに配置
- アクセス権限を定期的に確認
- 不要なファイルは削除

## エラーハンドリング

### アップロード失敗
- ネットワークエラー: リトライを提案
- 容量不足: Google Driveの容量を確認
- 権限エラー: アクセス権限を確認

### ファイルが見つからない
- ファイルパスを確認
- 相対パスと絶対パスの違いを説明

### 同名ファイルが存在
- 上書きするか、バージョン番号を付けるか確認
- デフォルトはバージョン番号を付ける

## 注意事項

- **元ファイルは必ずGoogle Driveに保存**（Obsidianには要点のみ）
- **ファイル名は分かりやすく**（後から検索しやすいように）
- **定期的に整理**（不要なファイルは削除またはアーカイブ）
- **Obsidianに必ず記録**（Google Driveとの連携を保つ）

## MCP設定

Google Drive MCP Serverの設定が必要です。

**config.json に追加:**
```json
{
  "mcpServers": {
    "google-drive": {
      "command": "node",
      "args": ["path/to/google-drive-mcp-server"],
      "env": {
        "GOOGLE_DRIVE_CREDENTIALS": "path/to/credentials.json"
      }
    }
  }
}
```

## 関連スキル

- `/gdrive-fetch` - Google Driveから元ファイルを取得
- `/gdrive-search` - Google Drive内を検索
- `/obsidian-meeting` - 議事録をローカルマウント経由で処理
- `/obsidian-project` - プロジェクトファイルの管理

## 関連ファイル

- 操作マニュアル: `C:/ObsidianVault/_Claude/操作マニュアル.md`
- 案件一覧: `C:/ObsidianVault/Master/案件一覧.md`
