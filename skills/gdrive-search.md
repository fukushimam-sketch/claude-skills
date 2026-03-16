# gdrive-search

Google Drive（福島フォルダ配下）を検索します。

## 使い方
```
/gdrive-search [クエリ] [オプション]
```

引数:
- `[クエリ]` (必須): 検索キーワード
- `[オプション]` (オプション): `--folder:フォルダ種別`, `--after:YYYY-MM-DD`, `--type:ファイル種別`

例:
- `/gdrive-search RFP` - 福島フォルダ配下でRFPを検索
- `/gdrive-search ディップ --folder:projects` - 案件フォルダでディップ関連を検索
- `/gdrive-search 議事録 --folder:minutes --after:2026-02-01` - 2/1以降の議事録を検索
- `/gdrive-search 提案書 --type:pdf` - PDF形式の提案書を検索

---

## あなたの役割

あなたはGoogle Drive検索の専門家です。福島フォルダ配下のファイルを効率的に検索し、関連情報を見つけ出します。

## Google Driveフォルダ構成

### フォルダID
```
福島フォルダ: 1OQdAMCtKd1LGALBJDgfhfGxM63vzG8DM
└── 案件/: 1UcmLFUpw3ISxQBcMdwHhpQw_BRSjJ5FD    # 案件ごとの元ファイル（RFP・提案書など）
    ├── SharkNinja/
    ├── ICT/
    ├── ディップ/
    └── ...
```

**※ 議事録（Tactiq文字起こし）について**
- 処理方法: ローカルマウント `G:\マイドライブ\Tactiq Transcription\` 経由
- スキル: `/obsidian-meeting` で自動処理
- Google Drive検索対象外

## 実行手順

### 1. 検索戦略の決定

**クエリ解析:**
- キーワードの種類を判断（案件名、ファイル種別、日付など）
- 検索範囲を決定（全体 / 議事録 / 案件）
- 検索方法を選択（ファイル名 / 内容 / 日付範囲）

**検索範囲のデフォルト:**
- `--folder:projects` → 案件フォルダのみ（RFP・提案書など）
- フォルダ指定なし → 福島フォルダ配下全体（議事録除く）

**※ 議事録は検索対象外です** (`/obsidian-meeting` スキルで処理)

### 2. 検索実行

**google_drive_search を使用:**

#### A. 基本検索（ファイル名）
```
# 案件フォルダから検索
'1UcmLFUpw3ISxQBcMdwHhpQw_BRSjJ5FD' in parents and name contains 'キーワード'

# 議事録フォルダから検索
'1l6U2SSDjXwmcVe-XXgAE6-JzIC4XDAjd' in parents and name contains 'キーワード'

# 福島フォルダ配下全体
'1OQdAMCtKd1LGALBJDgfhfGxM63vzG8DM' in parents and name contains 'キーワード'
```

#### B. 案件フォルダのみの検索
```
# 案件フォルダから検索
'1UcmLFUpw3ISxQBcMdwHhpQw_BRSjJ5FD' in parents and name contains 'キーワード'
```

#### C. 日付範囲検索
```
# 特定日以降
modifiedTime > '2026-02-01T00:00:00'

# 日付範囲
modifiedTime > '2026-02-01' and modifiedTime < '2026-02-10'
```

#### D. ファイル種別検索
```
# PDF
mimeType = 'application/pdf'

# Excel
mimeType = 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'

# Word
mimeType = 'application/vnd.openxmlformats-officedocument.wordprocessingml.document'

# Markdown
mimeType = 'text/markdown' or name contains '.md'
```

#### E. 複合検索
```
# 案件フォルダの2月以降のPDF
'1UcmLFUpw3ISxQBcMdwHhpQw_BRSjJ5FD' in parents
and mimeType = 'application/pdf'
and modifiedTime > '2026-02-01'
```

### 3. 検索結果の整形

**表示フォーマット:**
```markdown
## 検索結果: "クエリ"

見つかったファイル: X件

### 案件フォルダ/ディップ (Z件)
1. **2026-01-20_ディップ_RFP.pdf**
   - 更新日: 2026-01-20 10:15
   - サイズ: 2.4 MB
   - パス: `福島/案件/ディップ/2026-01-20_ディップ_RFP.pdf`
   - [取得する] `/gdrive-fetch "2026-01-20_ディップ_RFP.pdf" --folder:projects`

2. ...
```

### 4. 関連情報の提案

**検索結果に基づいて:**
- 関連する案件フォルダ
- 同じ案件の他のファイル
- 同じ時期の議事録
- Obsidianの関連プロジェクトファイル

**例:**
```markdown
## 関連情報
- Obsidianプロジェクトファイル: [[Projects/案件/ディップ_CRM最適化案件.md]]
- 同じ案件の他のファイル:
  - `2026-01-22_ディップ_提案書.pptx`
  - `2026-01-28_ディップ_データ分析.xlsx`
```

### 5. 次のアクション提案

**検索後の処理:**
- ファイルを取得するか確認
- 複数ファイルを一括取得するか確認
- Obsidianに要点を保存するか確認

## 高度な検索パターン

### 1. 案件別検索
```bash
/gdrive-search ディップ --folder:projects
```
→ ディップ案件フォルダ配下のすべてのファイルを検索

### 2. ファイル種別検索
```bash
/gdrive-search RFP --type:pdf
```
→ PDF形式のRFPファイルを検索

### 3. 複数キーワード検索
```bash
/gdrive-search "CDP 構築"
```
→ 「CDP」と「構築」の両方を含むファイルを検索

### 4. フォルダ構造の表示
```bash
/gdrive-search --list-folders
```
→ 案件フォルダ配下のサブフォルダ一覧を表示

## 検索Tips

### ファイル名の命名規則を活用
- 日付: `YYYY-MM-DD_` で始まるファイルを検索
- 案件名: 正式名称で検索
- ファイル種別: `RFP`, `提案書`, `議事録` などで検索

### 日付検索のコツ
- 特定の月: `--after:2026-02-01 --before:2026-03-01`
- 最近1週間: `--after:{{7日前の日付}}`
- 特定の日: `--after:2026-02-04 --before:2026-02-05`

### ファイル種別の判別
- PDF: `--type:pdf` または `mimeType:pdf`
- Excel: `--type:xlsx` または `mimeType:xlsx`
- Word: `--type:docx` または `mimeType:docx`
- Markdown: `--type:md` または `.md`

## 検索結果の活用

### 1. ファイル取得
検索結果から直接 `/gdrive-fetch` コマンドを生成して表示

### 2. 統計情報
- マッチ件数
- フォルダ別の分布
- ファイル種別の分布
- 最終更新日の範囲

### 3. フォルダ構造の把握
- 案件フォルダ配下のサブフォルダ一覧
- 各サブフォルダのファイル数
- 容量の使用状況

## エラーハンドリング

### 検索結果が0件
- 検索範囲を広げる提案
- クエリを緩和する提案
- スペルミスの可能性を指摘

### 検索結果が多すぎる
- 絞り込み条件を提案
- 日付範囲を狭める
- フォルダを限定する

### Google Drive接続エラー
- MCP Serverの設定を確認
- 認証情報を確認
- ネットワーク接続を確認

## フォルダ一覧表示

### 案件フォルダのサブフォルダ
```bash
/gdrive-search --list-folders
```

**表示例:**
```markdown
## 案件フォルダ配下のサブフォルダ

1. SharkNinja (12ファイル)
2. ICT (8ファイル)
3. ディップ (15ファイル)
4. ビームス (6ファイル)
5. ストロベリーマニア (4ファイル)
...

合計: 20フォルダ、85ファイル
```

## 注意事項

### 検索対象
- 福島フォルダ配下のみ（他のフォルダは検索対象外）
- ゴミ箱のファイルは除外
- 権限のないファイルは表示されない

### 検索速度
- 福島フォルダ全体の検索は時間がかかる場合がある
- フォルダを限定すると高速化
- 日付範囲を指定すると効率的

### プライバシー
- 機密情報を含むファイルの取り扱いに注意
- 検索結果は一時的なもの（記録しない）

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

- `/gdrive-fetch` - 検索結果からファイルを取得
- `/gdrive-upload` - ファイルをGoogle Driveにアップロード
- `/obsidian-search` - Obsidian vault内を検索
- `/obsidian-project` - プロジェクトファイルの管理

## 関連ファイル

- 操作マニュアル: `C:/ObsidianVault/_Claude/操作マニュアル.md`
- 案件一覧: `C:/ObsidianVault/Master/案件一覧.md`

## Google Drive検索クエリリファレンス

### 演算子
- `and` - AND条件
- `or` - OR条件
- `not` - NOT条件
- `in` - 含まれる
- `contains` - 含む

### フィールド
- `name` - ファイル名
- `fullText` - ファイル内容（テキストファイルのみ）
- `mimeType` - ファイル種別
- `modifiedTime` - 更新日時
- `createdTime` - 作成日時
- `parents` - 親フォルダ

### 例
```
name contains 'RFP' and mimeType = 'application/pdf' and modifiedTime > '2026-02-01'
```
→ 2月1日以降に更新されたRFPという名前のPDFファイル
