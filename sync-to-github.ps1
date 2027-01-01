# 将本机插件目录的最新选股技能一键推送到 GitHub（免装 Git，调用 Antigravity 官方 GitHub 插件 gh）
param(
    [string]$Repo = "529919730-prog/my-stock-picker",
    [string]$Branch = "main",
    [string]$Message = "更新选股技能与排雷规则"
)

$ErrorActionPreference = "Continue"
$gh = "$env:USERPROFILE\.gemini\config\plugins\github\skills\github\scripts\gh.cmd"
if (-not (Test-Path $gh)) { $gh = "gh" }

$sourceRoot = "$env:USERPROFILE\.gemini\config\plugins\my-stock-picker"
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

Write-Output "正在将本机 $sourceRoot 同步推送至 https://github.com/$Repo ($Branch)..."
foreach ($rel in $files) {
    $localPath = Join-Path $sourceRoot ($rel -replace "/", "\")
    if (-not (Test-Path $localPath)) { continue }
    $bytes = [System.IO.File]::ReadAllBytes($localPath)
    $b64 = [Convert]::ToBase64String($bytes)

    $shaRaw = & $gh api -X GET "repos/$Repo/contents/$rel" -f "ref=$Branch" --jq ".sha" 2>$null
    $shaStr = ($shaRaw | Out-String).Trim()
    $hasSha = ($LASTEXITCODE -eq 0 -and $shaStr -match '^[0-9a-f]{40}$')
    $payloadObj = @{
        message = "$Message ($rel)"
        content = $b64
        branch  = $Branch
    }
    if ($hasSha) {
        $payloadObj["sha"] = $shaStr
    }
    $tmpJson = [System.IO.Path]::GetTempFileName()
    try {
        [System.IO.File]::WriteAllText($tmpJson, ($payloadObj | ConvertTo-Json -Compress), (New-Object System.Text.UTF8Encoding($false)))
        $url = & $gh api -X PUT "repos/$Repo/contents/$rel" --input $tmpJson --jq ".content.html_url"
        if ($LASTEXITCODE -ne 0) { throw "Failed to upload $rel" }
        Write-Output "  [已推送] $rel -> $url"
    } finally {
        Remove-Item $tmpJson -Force -ErrorAction SilentlyContinue
    }
}
Write-Output "✅ 全部文件已同步至 GitHub 最新版本！"
