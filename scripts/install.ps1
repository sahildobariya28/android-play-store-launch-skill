# Install the android-play-store-launch skill into your coding agents (Windows).
#
# One command (PowerShell):
#   irm https://raw.githubusercontent.com/sahildobariya28/android-play-store-launch-skill/main/scripts/install.ps1 | iex
#
# With options, download first:
#   irm https://raw.githubusercontent.com/sahildobariya28/android-play-store-launch-skill/main/scripts/install.ps1 -OutFile install.ps1
#   .\install.ps1 -Agent claude
#   .\install.ps1 -Project
#
# Copies skills/android-play-store-launch/ into:
#   ~\.agents\skills\   (Codex, Cursor, Gemini CLI, Copilot, and others)
#   ~\.claude\skills\   (Claude Code)
# Re-running updates the skill in place.

param(
    [ValidateSet("all", "claude", "claude-code", "codex", "cursor")]
    [string]$Agent = "all",
    [switch]$Project
)

$ErrorActionPreference = "Stop"
$Repo = "sahildobariya28/android-play-store-launch-skill"
$Skill = "android-play-store-launch"
$Base = if ($Project) { (Get-Location).Path } else { $HOME }

$Tmp = Join-Path ([System.IO.Path]::GetTempPath()) ([System.Guid]::NewGuid().ToString())
New-Item -ItemType Directory -Path $Tmp | Out-Null
try {
    $Url = "https://codeload.github.com/$Repo/zip/refs/heads/main"
    Write-Host "Downloading $Skill from github.com/$Repo ..."
    Invoke-WebRequest -Uri $Url -OutFile (Join-Path $Tmp "repo.zip")
    Expand-Archive -Path (Join-Path $Tmp "repo.zip") -DestinationPath $Tmp

    $Src = Get-ChildItem -Path $Tmp -Directory -Recurse |
        Where-Object { $_.FullName -like "*\skills\$Skill" } |
        Select-Object -First 1
    if (-not $Src -or -not (Test-Path (Join-Path $Src.FullName "SKILL.md"))) {
        throw "Skill folder not found in the downloaded archive."
    }

    function Install-To($Dest) {
        $Parent = Split-Path $Dest -Parent
        New-Item -ItemType Directory -Force -Path $Parent | Out-Null
        if (Test-Path $Dest) { Remove-Item -Recurse -Force $Dest }
        Copy-Item -Recurse $Src.FullName $Dest
        Write-Host "  OK $Dest"
    }

    Write-Host "Installing for: $Agent"
    switch ($Agent) {
        "all" {
            Install-To (Join-Path $Base ".agents\skills\$Skill")
            Install-To (Join-Path $Base ".claude\skills\$Skill")
        }
        { $_ -in "claude", "claude-code" } {
            Install-To (Join-Path $Base ".claude\skills\$Skill")
        }
        { $_ -in "codex", "cursor" } {
            Install-To (Join-Path $Base ".agents\skills\$Skill")
        }
    }

    Write-Host ""
    Write-Host "Done. Restart your coding agent (or start a new session) and ask it to"
    Write-Host "audit your app for Play Store readiness - the skill loads automatically."
}
finally {
    Remove-Item -Recurse -Force $Tmp -ErrorAction SilentlyContinue
}
