# 免登录、免装 Git：从开源 GitHub 仓库一键下载/更新最新版《低位科技困境反转选股法》
# 适用：任何 Windows 电脑、任何账号（无需登录 GitHub、无需安装 Git 或任何插件）
param(
    [string]$Repo = "529919730-prog/my-stock-picker",
    [string]$Branch = "main"
)

$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"

$targetRoot = "$env:USERPROFILE\.gemini\config\plugins\my-stock-picker"
$baseUrl = "https://raw.githubusercontent.com/$Repo/$Branch"
$files = @(
    "LICENSE",
    ".gitignore",
    "plugin.json",
    "README.md",
    "rules/AGENTS.md",
    "skills/my-stock-picker/SKILL.md",
    "install.bat",
    "install.sh",
    "install-online.sh",
    "update.bat",
    "push.bat",
    "sync-from-github.ps1",
    "sync-to-github.ps1"
)

Write-Output "============================================================"
Write-Output "  正在免登录拉取最新版《低位科技困境反转选股法》"
Write-Output "  开源仓库: https://github.com/$Repo ($Branch)"
Write-Output "============================================================"

foreach ($rel in $files) {
    $url = "$baseUrl/$rel"
    $destPath = Join-Path $targetRoot ($rel -replace "/", "\")
    $parentDir = Split-Path -Parent $destPath
    if (-not (Test-Path $parentDir)) { New-Item -ItemType Directory -Force -Path $parentDir | Out-Null }
    Invoke-WebRequest -Uri $url -OutFile $destPath -UseBasicParsing -TimeoutSec 20
    Write-Output "  [已更新] $rel"
}

$ver = (Get-Content -Raw -Encoding UTF8 (Join-Path $targetRoot "plugin.json") | ConvertFrom-Json).version
Write-Output ""
Write-Output "✅ 同步完成！当前本机已更新至最新版 v$ver（目录: $targetRoot）"
Write-Output "打开或刷新 Antigravity 即可自动生效。"
