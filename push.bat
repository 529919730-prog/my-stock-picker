@echo off
chcp 65001 >nul
setlocal

cd /d "%~dp0"
where git >nul 2>&1
if errorlevel 1 (
    echo [提示] 当前电脑尚未安装 Git，无法推送更新。
    echo 请先安装 Git for Windows: https://git-scm.com/downloads
    pause
    exit /b 1
)

set /p MSG="请输入本次技能更新说明（直接回车使用默认说明）: "
if "%MSG%"=="" set "MSG=更新选股技能规则与排雷经验"

echo ============================================================
echo   正在同步本地改动并推送到 GitHub...
echo ============================================================
git add .
git commit -m "%MSG%"
git pull --rebase origin main
git push origin main

echo.
echo [完成] 已同步推送到 GitHub，其他电脑运行 update.bat 即可获取最新版！
pause
