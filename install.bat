@echo off
chcp 65001 > nul
echo Claude Code スキルをインストールしています...

if not exist "%USERPROFILE%\.claude\skills" (
    mkdir "%USERPROFILE%\.claude\skills"
)

copy /Y "%~dp0skills\*.md" "%USERPROFILE%\.claude\skills\" > nul

echo.
echo 完了しました！
echo インストールされたスキル:
echo   /gog-sheets    - スプレッドシートの読み書き
echo   /gdocs-create  - Google Doc作成
echo   /gdrive-upload - Driveへのアップロード
echo   /gdrive-fetch  - Driveからファイル取得
echo   /gdrive-search - Driveを検索
echo   /ec-research   - ECサイト規模調査
echo.
echo Claude Codeを再起動してください。
pause
