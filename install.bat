@echo off
chcp 65001 >nul
setlocal

set "TARGET=%USERPROFILE%\.gemini\config\plugins\my-stock-picker"
echo ============================================================
echo   正在安装专属选股技能：低位科技困境反转选股法 (my-stock-picker)
echo ============================================================
echo 目标目录: %TARGET%

if not exist "%TARGET%" mkdir "%TARGET%"
if not exist "%TARGET%\rules" mkdir "%TARGET%\rules"
if not exist "%TARGET%\skills\my-stock-picker" mkdir "%TARGET%\skills\my-stock-picker"

copy /Y "%~dp0plugin.json" "%TARGET%\plugin.json" >nul
copy /Y "%~dp0README.md" "%TARGET%\README.md" >nul
copy /Y "%~dp0rules\AGENTS.md" "%TARGET%\rules\AGENTS.md" >nul
copy /Y "%~dp0skills\my-stock-picker\SKILL.md" "%TARGET%\skills\my-stock-picker\SKILL.md" >nul

echo.
echo [成功] 插件已安装完成！
echo 打开或刷新 Antigravity 后即可自动生效，直接对话选股、分析个股或体检持仓即可调用。
echo.
pause
