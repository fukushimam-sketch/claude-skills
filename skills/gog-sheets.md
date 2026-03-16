# gog Sheets Manager

gog CLI を使って Google Sheets を操作するスキル。メタデータ取得、データ読み込み、データ書き込みを自動実行。

## 使い方

```
/gog-sheets <action> [arguments]
```

### アクション一覧

#### 1. メタデータ取得（タブ一覧）
```
/gog-sheets metadata <spreadsheet-id>
```
- スプレッドシート内の全シートタブ名を取得
- 各タブのシート ID、行数、列数を表示

#### 2. セルデータ読み込み
```
/gog-sheets read <spreadsheet-id> <sheet-name> <range>
```
- 例: `/gog-sheets read 1F-DFMGOMo0JnqIj537N-Y2ONDDUXqBqzoqlDbTYegHA "PJ概要" "A1:C10"`
- 指定範囲のセルデータを取得

#### 3. データ書き込み（上書き）
```
/gog-sheets write <spreadsheet-id> <sheet-name> <range> <values>
```
- 例: `/gog-sheets write 1F-DFMGOMo0JnqIj537N-Y2ONDDUXqBqzoqlDbTYegHA "PJ概要" "A1" "value1|value2|value3"`
- パイプ区切り（`|`）で複数値を入力

#### 4. データ追記
```
/gog-sheets append <spreadsheet-id> <sheet-name> <range> <values>
```
- 既存データの後ろに行を追加

#### 5. 範囲をクリア
```
/gog-sheets clear <spreadsheet-id> <sheet-name> <range>
```
- 指定範囲をクリア

#### 6. タブを追加（新規）
```
/gog-sheets add-tab <spreadsheet-id> <sheet-name>
```
- 新しいシートタブを追加
- 例: `/gog-sheets add-tab 1F-DFMGOMo0JnqIj537N-Y2ONDDUXqBqzoqlDbTYegHA "新規タブ"`

#### 7. テーブル作成（複数セルに分散）
```
/gog-sheets create-table <spreadsheet-id> <sheet-name> <start-range>
```
- Service Account を使用してテーブルを作成
- 複数値を自動的に複数セルに分散
- 例: `/gog-sheets create-table 1dON45fNnXTWTs2I-SKeL9jx7ailUXG6pDPVk1AOCftU "シート1" "A1"`

#### 8. 集計関数を追加
```
/gog-sheets add-aggregation <spreadsheet-id> <sheet-name> <start-range>
```
- 集計関数（SUM, AVERAGE, COUNT, COUNTIF など）を自動追加
- 新規タブに集計結果をまとめることが可能
- 例: `/gog-sheets add-aggregation 1dON45fNnXTWTs2I-SKeL9jx7ailUXG6pDPVk1AOCftU "集計" "A1"`

## 前提条件

- ✅ gog CLI がインストール済み: `C:\Users\PG-75\scoop\apps\gogcli\0.11.0\gog.exe`
- ✅ Google 認証済み: `gog auth add fukushima_m@project-g.co.jp`
- ✅ credentials.json: `C:\Users\PG-75\AppData\Roaming\gogcli\credentials.json`
- ✅ Service Account キー: `C:\Users\PG-75\service_account.json`（API操作用）
- ✅ Python スクリプト: `C:\Users\PG-75\add_sheet_tab.py`（タブ追加実装）
- ✅ Python 依存関係: `google-auth`, `google-api-python-client`

## あなたの役割

1. アクションを判定（add-tab の場合は Python スクリプトを実行）
2. gog CLI コマンド or Python スクリプトを実行
3. PowerShell / bash / Python で実行
4. 結果を見やすく表示

## 実行手順

### メタデータ取得の例
```powershell
"C:\Users\PG-75\scoop\apps\gogcli\0.11.0\gog.exe" sheets metadata "<spreadsheet-id>"
```

### データ書き込みの例
```powershell
"C:\Users\PG-75\scoop\apps\gogcli\0.11.0\gog.exe" sheets update "<spreadsheet-id>" "シート名!A1" "値1" "値2" "値3"
```

### データ読み込みの例
```powershell
"C:\Users\PG-75\scoop\apps\gogcli\0.11.0\gog.exe" sheets get "<spreadsheet-id>" "シート名!A1:C10"
```

### タブ追加の例
```bash
python "C:\Users\PG-75\add_sheet_tab.py" "<spreadsheet-id>" "新規タブ名"
```

### テーブル作成の例
```python
# Python で Google Sheets API を使ってテーブル作成
from google.oauth2.service_account import Credentials
from googleapiclient.discovery import build

SCOPES = ['https://www.googleapis.com/auth/spreadsheets']
SERVICE_ACCOUNT_FILE = Path.home() / 'service_account.json'

creds = Credentials.from_service_account_file(str(SERVICE_ACCOUNT_FILE), scopes=SCOPES)
service = build('sheets', 'v4', credentials=creds)

values = [
    ['名前', '年齢', '部門', '給与'],
    ['太郎', 30, '営業', '500万'],
    ['花子', 28, '技術', '480万'],
]

body = {'values': values}
result = service.spreadsheets().values().update(
    spreadsheetId=spreadsheet_id,
    range='シート1!A1',
    valueInputOption='USER_ENTERED',
    body=body
).execute()

print(f"✅ テーブル作成完了\n   更新セル数: {result.get('updatedCells')}")
```

### 集計関数の例
```python
# 集計関数を含むデータを作成
values = [
    ['集計項目', '結果'],
    ['総人数', '=COUNTA(シート1!A2:A5)'],
    ['営業部門の人数', '=COUNTIF(シート1!C2:C5,"営業")'],
    ['平均年齢', '=AVERAGE(シート1!B2:B5)'],
    ['最年長', '=MAX(シート1!B2:B5)'],
    ['最年少', '=MIN(シート1!B2:B5)'],
]

body = {'values': values}
result = service.spreadsheets().values().update(
    spreadsheetId=spreadsheet_id,
    range='集計!A1',
    valueInputOption='USER_ENTERED',
    body=body
).execute()

print(f"✅ 集計シート作成完了\n   更新セル数: {result.get('updatedCells')}")
```

## 実行ルール

1. **シート名の形式**: シート名を `!` で range と繋ぐ（例: `"PJ概要!A1:B10"`）
2. **複数行の入力**: コマンドライン引数で複数値を渡す（パイプ区切りまたはスペース区切り）
3. **特殊文字**: シート名に空白や特殊文字がある場合はクォートで囲む
4. **確認**: 書き込み前に範囲とデータを確認してから実行

## トラブルシューティング

- **"No data found"**: セルが空いているか、範囲が正しいか確認
- **認証エラー**: `gog auth add fukushima_m@project-g.co.jp` を再実行
- **範囲指定エラー**: A1 notation（例: `A1:B10`）形式で指定
- **タブ追加時に "Sheet with name already exists"**: 別のタブ名を使用
- **Service Account 権限エラー**: スプレッドシートが `sheets-api-bot@gen-lang-client-0964875527.iam.gserviceaccount.com` に共有されているか確認

---

**最新のスプレッドシート ID**：
- 【DX UNIT】統合管理シート: `1F-DFMGOMo0JnqIj537N-Y2ONDDUXqBqzoqlDbTYegHA`
- 【テスト用】タブ追加・テーブル作成・集計: `1dON45fNnXTWTs2I-SKeL9jx7ailUXG6pDPVk1AOCftU`
