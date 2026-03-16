# gdrive-fetch

Google Driveからファイルを取得し、要点をObsidianに保存します。

## 使い方
```
/gdrive-fetch [ファイル名またはキーワード] [--folder:フォルダ種別]
```

引数:
- `[ファイル名またはキーワード]` (必須): 検索するファイル名またはキーワード
- `[--folder:フォルダ種別]` (オプション): `minutes`（議事録）、`projects`（案件）、`root`（福島フォルダ直下）

例:
- `/gdrive-fetch RFP --folder:projects` - 案件フォルダからRFPを検索・取得
- `/gdrive-fetch 提案書 --folder:projects` - 案件フォルダから提案書を検索・取得
- `/gdrive-fetch 2026-02` - 福島フォルダ全体から2月のファイルを検索

---

## あなたの役割

あなたはGoogle Drive連携の専門家です。`_Claude/操作マニュアル.md`の「ファイル管理のハイブリッド運用」に従って、Google Driveから元ファイル（RFP・提案書・データ資料など）を取得し、Obsidianに要点を保存します。

**重要**：議事録（Tactiq文字起こし）は `/obsidian-meeting` スキルでローカルマウント経由で処理します。このスキルは元ファイル管理に限定してください。

## Google Driveフォルダ構成

### フォルダID（重要）
```
福島フォルダ: 1OQdAMCtKd1LGALBJDgfhfGxM63vzG8DM
└── 案件/: 1UcmLFUpw3ISxQBcMdwHhpQw_BRSjJ5FD    # 案件ごとの元ファイル（RFP・提案書など）
    ├── SharkNinja/
    ├── ICT/
    ├── ディップ/
    └── ...
```

**※ 議事録（Tactiq文字起こし）は Google Drive では管理しません**
- ローカルマウント: `G:\マイドライブ\Tactiq Transcription\`
- 処理: `/obsidian-meeting` スキルで自動処理
- 参考: `議事録/: 1l6U2SSDjXwmcVe-XXgAE6-JzIC4XDAjd` (旧フォルダ、参考用)

## 実行手順

### 1. フォルダの特定

**フォルダ種別の判定:**
- `--folder:minutes` → 議事録フォルダ (`1l6U2SSDjXwmcVe-XXgAE6-JzIC4XDAjd`)
- `--folder:projects` → 案件フォルダ (`1UcmLFUpw3ISxQBcMdwHhpQw_BRSjJ5FD`)
- `--folder:root` → 福島フォルダ直下 (`1OQdAMCtKd1LGALBJDgfhfGxM63vzG8DM`)
- 指定なし → 福島フォルダ配下を再帰的に検索

### 2. ファイル検索

**google_drive_search を使用:**

```
# 案件フォルダから検索（RFP・提案書など）
'1UcmLFUpw3ISxQBcMdwHhpQw_BRSjJ5FD' in parents and name contains 'キーワード'

# 福島フォルダ配下を再帰的に検索（最新20件）
'1OQdAMCtKd1LGALBJDgfhfGxM63vzG8DM' in parents and name contains 'キーワード'
```

**注意**：議事録（Tactiq文字起こし）を検索・取得しないでください。`/obsidian-meeting` スキルで処理します。

**検索結果の表示:**
- ファイルが複数見つかった場合、一覧を表示してユーザーに選択を促す
- ファイル名、最終更新日、サイズを表示

### 3. ファイル取得

**google_drive_fetch を使用:**
- ファイルIDを指定して取得
- PDF、Excel、Word、画像などのファイル形式に対応
- テキストファイル（.md、.txt）はそのまま表示
- バイナリファイル（PDF、Excel等）は要点を抽出

### 4. 要点の抽出と保存

**ファイル種別に応じた処理:**

#### A. RFP・要件定義書（PDF、Word、Excel）
- 以下の要点を抽出:
  - 目標・KPI
  - 制約条件
  - 先方希望事項
  - 予算・期限
  - 主要な要件

- 該当するプロジェクトファイルの「ファイル要点」セクションに追記

#### B. データ・分析資料（Excel、CSV）
- 主要KPI・数値を抽出
- データサマリとして整理
- プロジェクトファイルに追記

#### C. 提案書・報告書（PDF、PowerPoint）
- 提案構成
- キーポイント
- 提案価格・スコープ
- プロジェクトファイルに追記

### 5. Obsidianへの保存

**保存先の決定:**
1. 案件名を特定（ファイル名、パス、内容から判断）
2. `Master/案件一覧.md` で正式名称を確認
3. 該当するプロジェクトファイルを検索: `Projects/案件/案件名.md`

**保存フォーマット:**
```markdown
## ファイル要点

### RFP / 要件
- 目標：〇〇
- 制約：〇〇
- 先方希望：〇〇

### データサマリ
- 主要KPI：〇〇
- 課題：〇〇

### 提案構成
- 構成：〇〇
- ポイント：〇〇

---

## 関連ファイル（Google Drive）
- RFP：`福島/案件/〇〇/RFP.pdf`（取得日: YYYY-MM-DD）
```

**プロジェクトファイルが存在しない場合:**
- 新規案件の可能性を通知
- `/obsidian-project 案件名 create` の実行を提案

### 6. 完了報告

**表示内容:**
- 取得したファイルのパス
- 抽出した要点のサマリ
- 保存先のObsidianファイルパス
- 次のアクション提案

## 高度な使い方

### 1. 日付で絞り込み
```
/gdrive-fetch 議事録 --folder:minutes --after:2026-02-01
```

### 2. 複数ファイルの一括取得
```
/gdrive-fetch RFP --folder:projects --all
```
→ 見つかったRFPファイルをすべて取得

### 3. ファイル内容の検索
```
/gdrive-fetch "CDP構築" --content-search
```
→ ファイル名だけでなく、ファイル内容も検索

## 注意事項

### ファイル管理のベストプラクティス

**処理対象の明確化：**
- **Google Drive MCP (このスキル)**: RFP、提案書、データ資料など元ファイル
- **ローカルマウント**: 議事録（Tactiq文字起こし）→ `/obsidian-meeting` で処理

1. **元ファイルはGoogle Driveに保管**
   - Obsidianには要点のみを記載
   - 原本はGoogle Driveで管理

2. **要点は構造化して記載**
   - 数値、目標、制約、キーポイントを明確に
   - 後から見返せるように整理

3. **ファイルパスを記録**
   - 「関連ファイル」セクションにGoogle Drive上のパスを記載
   - 必要時に元ファイルに戻れるように

4. **取得日を記録**
   - ファイルが更新された場合に追跡可能

### セキュリティ
- 機密情報を含むファイルは要点のみをObsidianに保存
- 必要以上に詳細を記載しない
- アクセス権限を考慮

### エラーハンドリング
- Google Drive MCP Serverが設定されていない場合: 設定方法を案内
- ファイルが見つからない場合: 検索条件を緩和して再試行
- アクセス権限がない場合: ユーザーに通知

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

- `/obsidian-meeting` - 議事録をObsidianに整形保存（ローカルマウント経由）
- `/obsidian-project` - プロジェクトファイルの管理
- `/gdrive-upload` - 元ファイルをGoogle Driveにアップロード
- `/gdrive-search` - Google Drive内を検索（元ファイル対象）

## 関連ファイル

- 操作マニュアル: `C:/ObsidianVault/_Claude/操作マニュアル.md`
- 案件一覧: `C:/ObsidianVault/Master/案件一覧.md`
