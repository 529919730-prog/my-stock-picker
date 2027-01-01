@echo off
chcp 65001 >nul
setlocal

cd /d "%~dp0"
where git >nul 2>&1
if errorlevel 1 (
    echo [提示] 当前电脑尚未安装 Git，无法直接拉取更新。
    echo 请先安装 Git for Windows: https://git-scm.com/downloads
    echo 或直接去 GitHub 网页下载最新 ZIP 后双击 install.bat 覆盖更新。
    pause
    exit /b 1
)

echo ============================================================
echo   正在从 GitHub 拉取最新版《低位科技困境反转选股法》...
echo ============================================================
git pull --rebase origin main
if errorlevel 1 (
    echo [失败] 拉取遇到冲突或网络问题，请把报错发给 Antigravity 帮你处理。
    pause
    exit /b 1
)

echo.
echo [成功] 已更新至最新版本！
pause
