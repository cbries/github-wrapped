$ErrorActionPreference = 'Stop'
$Root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$TempHome = Join-Path ([IO.Path]::GetTempPath()) "github-wrapped tests $([guid]::NewGuid().ToString('N'))"
[IO.Directory]::CreateDirectory($TempHome) | Out-Null
$Install = Join-Path $Root 'scripts/install.ps1'
$Uninstall = Join-Path $Root 'scripts/uninstall.ps1'

function Invoke-Child([string]$Script, [string[]]$Arguments, [int]$ExpectedExit = 0) {
    $Output = & pwsh -NoLogo -NoProfile -File $Script @Arguments 2>&1
    $Code = $LASTEXITCODE
    if ($Code -ne $ExpectedExit) {
        throw "Expected exit $ExpectedExit, got $Code. Output: $($Output -join [Environment]::NewLine)"
    }
    return ($Output -join [Environment]::NewLine)
}

try {
    Invoke-Child $Install @('-Help') | Out-Null
    Invoke-Child $Uninstall @('-Help') | Out-Null
    $TargetBase = Join-Path $TempHome 'custom skills'
    $Destination = Join-Path $TargetBase 'github-wrapped'

    Invoke-Child $Install @('-Target', $TargetBase, '-DryRun') | Out-Null
    if (Test-Path -LiteralPath $Destination) { throw 'Dry run created files.' }

    Invoke-Child $Install @('-Target', $TargetBase) | Out-Null
    if ((Get-FileHash (Join-Path $Root 'SKILL.md')).Hash -ne
        (Get-FileHash (Join-Path $Destination 'SKILL.md')).Hash) { throw 'Fresh install differs from source.' }
    if (-not (Test-Path (Join-Path $Destination 'references/analysis.md'))) { throw 'A required reference was not installed.' }
    $InstalledSkill = Get-Content -LiteralPath (Join-Path $Destination 'SKILL.md') -Raw
    foreach ($Match in [regex]::Matches($InstalledSkill, '\[[^\]]+\]\((references/[^)#]+)')) {
        if (-not (Test-Path -LiteralPath (Join-Path $Destination $Match.Groups[1].Value) -PathType Leaf)) {
            throw "Installed skill has a broken reference: $($Match.Groups[1].Value)"
        }
    }
    if (-not (Invoke-Child $Install @('-Target', $TargetBase)).StartsWith('Already current:')) {
        throw 'Repeat install was not idempotent.'
    }

    Add-Content -LiteralPath (Join-Path $Destination 'SKILL.md') 'local customization'
    Invoke-Child $Install @('-Target', $TargetBase) 1 | Out-Null
    if (-not (Get-Content (Join-Path $Destination 'SKILL.md') -Raw).Contains('local customization')) {
        throw 'A refused update overwrote customization.'
    }
    Invoke-Child $Install @('-Target', $TargetBase, '-Update') | Out-Null
    if ((Get-FileHash (Join-Path $Root 'SKILL.md')).Hash -ne
        (Get-FileHash (Join-Path $Destination 'SKILL.md')).Hash) { throw 'Update did not install the current source.' }
    $Backup = Get-ChildItem -LiteralPath $TargetBase -Directory -Filter 'github-wrapped.backup-*' |
        Select-Object -First 1
    if (-not $Backup -or -not (Get-Content (Join-Path $Backup.FullName 'SKILL.md') -Raw).Contains('local customization')) {
        throw 'Update did not preserve a backup.'
    }

    Invoke-Child $Uninstall @('-Target', $TargetBase, '-DryRun') | Out-Null
    Add-Content -LiteralPath (Join-Path $Destination 'SKILL.md') 'user edit to preserve'
    Invoke-Child $Uninstall @('-Target', $TargetBase) | Out-Null
    if (-not (Get-Content (Join-Path $Destination 'SKILL.md') -Raw).Contains('user edit to preserve')) {
        throw 'Uninstall removed a modified file.'
    }
    if (-not (Test-Path (Join-Path $Destination 'references/analysis.md'))) {
        throw 'Uninstall partially removed a customized installation.'
    }
    Copy-Item -LiteralPath (Join-Path $Root 'SKILL.md') -Destination (Join-Path $Destination 'SKILL.md') -Force
    Invoke-Child $Uninstall @('-Target', $TargetBase) | Out-Null
    if (Test-Path -LiteralPath $Destination) { throw 'Uninstall did not remove the clean installation.' }

    $OlderBase = Join-Path $TempHome 'older installation'
    Invoke-Child $Install @('-Target', $OlderBase) | Out-Null
    Set-Content -LiteralPath (Join-Path $OlderBase 'github-wrapped/.github-wrapped-install') 'github-wrapped-install 0.9.9'
    Invoke-Child $Uninstall @('-Target', $OlderBase) | Out-Null
    if (Test-Path -LiteralPath (Join-Path $OlderBase 'github-wrapped')) { throw 'Uninstall rejected an older marked version.' }

    $Foreign = Join-Path $TempHome 'foreign skills'
    [IO.Directory]::CreateDirectory((Join-Path $Foreign 'github-wrapped')) | Out-Null
    Set-Content -LiteralPath (Join-Path $Foreign 'github-wrapped/custom.txt') 'do not replace'
    Invoke-Child $Install @('-Target', $Foreign) 1 | Out-Null
    if (-not (Test-Path (Join-Path $Foreign 'github-wrapped/custom.txt'))) { throw 'Foreign file was overwritten.' }

    $Broken = Join-Path $TempHome 'broken project'
    [IO.Directory]::CreateDirectory((Join-Path $Broken 'scripts')) | Out-Null
    Copy-Item -LiteralPath $Install -Destination (Join-Path $Broken 'scripts/install.ps1')
    Invoke-Child (Join-Path $Broken 'scripts/install.ps1') @('-Target', (Join-Path $TempHome 'missing source')) 1 | Out-Null

    $env:GITHUB_WRAPPED_HOME = Join-Path $TempHome 'all targets'
    Invoke-Child $Install @('-All', '-DryRun') | Out-Null
    if (Test-Path (Join-Path $env:GITHUB_WRAPPED_HOME '.copilot/skills/github-wrapped')) {
        throw 'All-target dry run created files.'
    }
    Invoke-Child $Install @('-All') | Out-Null
    foreach ($Folder in @('.copilot', '.claude', '.agents')) {
        if (-not (Test-Path (Join-Path $env:GITHUB_WRAPPED_HOME "$Folder/skills/github-wrapped/SKILL.md"))) {
            throw "All-target installation missed $Folder."
        }
    }
    Invoke-Child $Uninstall @('-All') | Out-Null
    Remove-Item Env:GITHUB_WRAPPED_HOME

    Invoke-Child $Install @('-All', '-Target', $TargetBase) 2 | Out-Null
    Write-Output 'PowerShell installer tests (fresh, repeat, update backup, dry-run, missing source, conflict, uninstall, all targets, spaces): OK'
}
finally {
    if (Test-Path -LiteralPath $TempHome) {
        Remove-Item -LiteralPath $TempHome -Recurse -Force
    }
    Remove-Item Env:GITHUB_WRAPPED_HOME -ErrorAction SilentlyContinue
}
