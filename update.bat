@echo off
echo ============================================
echo   Table-links - Update Script
echo ============================================
echo.

REM Convert CSV to JSON (inline PowerShell - relative paths only)
echo Converting DashLinks.csv to links.json...
powershell -NoProfile -Command ^
  "$csv = Import-Csv -Path '%~dp0DashLinks.csv';" ^
  "$entries = @();" ^
  "foreach ($row in $csv) {" ^
  "  $entries += @{" ^
  "    category = $row.Category;" ^
  "    name = $row.Name;" ^
  "    description = $row.Description;" ^
  "    link = $row.Link" ^
  "  }" ^
  "}" ^
  "$entries | ConvertTo-Json -Depth 3 | Set-Content -Path '%~dp0links.json' -Encoding UTF8"
echo Done.
echo.

REM Git commit and push
echo Committing to Git...
cd /d "%~dp0"
git add .
git commit -m "Automated data refresh by update.bat"
git push
echo.
echo Done!
pause
