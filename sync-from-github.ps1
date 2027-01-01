# 从 GitHub 私有仓库拉取最新版《低位科技困境反转选股法》到本地插件目录（免装 Git，调用 Antigravity 官方 GitHub 插件 gh）
param(
    [string]$Repo = "529919730-prog/my-stock-picker",
    [string]$Branch = "main"
)

$ErrorActionPreference = "Continue"
$gh = "$env:USERPROFILE\.gemini\config\plugins\github\skills\github\scripts\gh.cmd"
if (-not (Test-Path $gh)) { $gh = "gh" }

$targetRoot = "$env:USERPROFILE\.gemini\config\plugins\my-stock-picker"
$files = @(
    ".gitignore",
    "plugin.json",
    "README.md",
    "rules/AGENTS.md",
    "skills/my-stock-picker/SKILL.md",
    "install.bat",
    "install.sh",
    "update.bat",
    "push.bat",
    "sync-from-github.ps1",
    "sync-to-github.ps1"
)

Write-Output "正在从 https://github.com/$Repo ($Branch) 同步最新版到本地插件目录..."
foreach ($rel in $files) {
    $rawOut = & $gh api -X GET "repos/$Repo/contents/$rel" -f "ref=$Branch" --jq ".content" 2>$null
    $raw = ($rawOut | Out-String).Trim()
    if ($LASTEXITCODE -ne 0 -or [string]::IsNullOrWhiteSpace($raw)) {
        Write-Output "  [跳过] 远端不存在: $rel"
        continue
    }
    $cleanB64 = ($raw -replace "`r|`n|\s", "")
    $bytes = [Convert]::FromBase64String($cleanB64)
    $destPath = Join-Path $targetRoot ($rel -replace "/", "\")
    $parentDir = Split-Path -Parent $destPath
    if (-not (Test-Path $parentDir)) { New-Item -ItemType Directory -Force -Path $parentDir | Out-Null }
    [System.IO.File]::WriteAllBytes($destPath, $bytes)
    Write-Output "  [已更新] $rel"
}
Write-Output "✅ 同步完成！当前本机已为 GitHub 最新版本。"
