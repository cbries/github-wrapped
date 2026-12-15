param(
    [string]$Target,
    [switch]$All,
    [switch]$DryRun,
    [switch]$Update,
    [switch]$Help
)

$ErrorActionPreference = 'Stop'
$Version = '1.0.0'
$SourceDir = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$ReferencesSource = Join-Path $SourceDir 'references'
$AgentsSource = Join-Path $SourceDir 'agents'
if (-not (Test-Path -LiteralPath $ReferencesSource -PathType Container) -or
    (Get-Item -LiteralPath $ReferencesSource).Attributes -band [IO.FileAttributes]::ReparsePoint -or
    -not (Test-Path -LiteralPath $AgentsSource -PathType Container) -or
    (Get-Item -LiteralPath $AgentsSource).Attributes -band [IO.FileAttributes]::ReparsePoint) {
    [Console]::Error.WriteLine("Error: Missing or symlinked source directory: $ReferencesSource")
    exit 1
}

function Show-Usage {
    @'
Usage: install.ps1 -Target copilot|claude|codex|SKILLS_DIR [-DryRun] [-Update]
       install.ps1 -All [-DryRun] [-Update]

Install the GitHub Wrapped skill without network access or elevated privileges.
SKILLS_DIR is a custom skills parent directory; github-wrapped/ is created in it.
'@ | Write-Output
}

function Stop-WithError([string]$Message) {
    [Console]::Error.WriteLine("Error: $Message")
    exit 1
}

if ($Help) {
    Show-Usage
    exit 0
}
if (($All -and $PSBoundParameters.ContainsKey('Target')) -or
    (-not $All -and -not $PSBoundParameters.ContainsKey('Target'))) {
    Show-Usage
    exit 2
}

$HomePath = if ($env:GITHUB_WRAPPED_HOME) { $env:GITHUB_WRAPPED_HOME } else { $HOME }
$Targets = @()
if ($All) {
    $Targets = @(
        @{ Name = 'copilot'; Base = (Join-Path $HomePath '.copilot/skills') },
        @{ Name = 'claude'; Base = (Join-Path $HomePath '.claude/skills') },
        @{ Name = 'codex'; Base = (Join-Path $HomePath '.agents/skills') }
    )
} else {
    switch ($Target) {
        'copilot' { $Targets = @(@{ Name = 'copilot'; Base = (Join-Path $HomePath '.copilot/skills') }) }
        'claude' { $Targets = @(@{ Name = 'claude'; Base = (Join-Path $HomePath '.claude/skills') }) }
        'codex' { $Targets = @(@{ Name = 'codex'; Base = (Join-Path $HomePath '.agents/skills') }) }
        default { $Targets = @(@{ Name = 'custom'; Base = [System.IO.Path]::GetFullPath($Target) }) }
    }
}

$Files = @('SKILL.md', 'agents/openai.yaml') +
    @(Get-ChildItem -LiteralPath (Join-Path $SourceDir 'references') -Filter '*.md' -File |
        Sort-Object Name | ForEach-Object { "references/$($_.Name)" })
foreach ($Relative in $Files) {
    $SourceFile = Join-Path $SourceDir $Relative
    if (-not (Test-Path -LiteralPath $SourceFile -PathType Leaf) -or
        (Get-Item -LiteralPath $SourceFile).Attributes -band [IO.FileAttributes]::ReparsePoint) {
        Stop-WithError "Missing source file: $SourceFile"
    }
}
if ($Files.Count -lt 3) {
    Stop-WithError "No Markdown references found in $SourceDir/references"
}

function Test-Managed([string]$Destination) {
    $Marker = Join-Path $Destination '.github-wrapped-install'
    $Manifest = Join-Path $Destination '.github-wrapped-manifest'
    if (-not (Test-Path -LiteralPath $Destination -PathType Container) -or
        (Get-Item -LiteralPath $Destination).Attributes -band [IO.FileAttributes]::ReparsePoint -or
        -not (Test-Path -LiteralPath $Marker -PathType Leaf) -or
        (Get-Item -LiteralPath $Marker -ErrorAction SilentlyContinue).Attributes -band [IO.FileAttributes]::ReparsePoint -or
        -not (Test-Path -LiteralPath $Manifest -PathType Leaf) -or
        (Get-Item -LiteralPath $Manifest -ErrorAction SilentlyContinue).Attributes -band [IO.FileAttributes]::ReparsePoint) {
        return $false
    }
    return ((Get-Content -LiteralPath $Marker -TotalCount 1) -match '^github-wrapped-install [0-9]+\.[0-9]+\.[0-9]+$')
}

function Test-Current([string]$Destination) {
    if (-not (Test-Managed $Destination)) { return $false }
    foreach ($Relative in $Files) {
        $Installed = Join-Path $Destination $Relative
        $Parent = Split-Path -Parent $Installed
        while ($Parent -and $Parent.StartsWith($Destination, [StringComparison]::OrdinalIgnoreCase)) {
            if ((Test-Path -LiteralPath $Parent) -and
                ((Get-Item -LiteralPath $Parent).Attributes -band [IO.FileAttributes]::ReparsePoint)) {
                Stop-WithError "Refusing symlinked managed directory: $Parent"
            }
            if ($Parent -eq $Destination) { break }
            $Parent = Split-Path -Parent $Parent
        }
        if (-not (Test-Path -LiteralPath $Installed -PathType Leaf) -or
            ((Get-Item -LiteralPath $Installed).Attributes -band [IO.FileAttributes]::ReparsePoint) -or
            (Get-FileHash -LiteralPath $Installed -Algorithm SHA256).Hash -ne
            (Get-FileHash -LiteralPath (Join-Path $SourceDir $Relative) -Algorithm SHA256).Hash) {
            return $false
        }
    }
    return $true
}

$Actions = @()
foreach ($Entry in $Targets) {
    $Destination = Join-Path $Entry.Base 'github-wrapped'
    if (Test-Path -LiteralPath $Destination) {
        if ((Get-Item -LiteralPath $Destination).Attributes -band [IO.FileAttributes]::ReparsePoint) {
            Stop-WithError "Refusing symlink target: $Destination"
        }
        if (Test-Managed $Destination) {
            if (Test-Current $Destination) {
                $Actions += 'current'
            } elseif ($Update) {
                $Actions += 'update'
            } else {
                Stop-WithError "The managed installation at '$Destination' differs from this version. Back it up and use -Update."
            }
        } elseif (-not (Get-ChildItem -LiteralPath $Destination -Force | Select-Object -First 1)) {
            $Actions += 'fresh'
        } else {
            Stop-WithError "Refusing to overwrite an unrecognized or non-directory target: $Destination"
        }
    } else {
        $Actions += 'fresh'
    }
}

for ($Index = 0; $Index -lt $Targets.Count; $Index++) {
    $Entry = $Targets[$Index]
    $Destination = Join-Path $Entry.Base 'github-wrapped'
    $Action = $Actions[$Index]
    if ($Action -eq 'current') {
        Write-Output "Already current: $Destination"
        continue
    }
    if ($DryRun) {
        Write-Output "Would $Action install at: $Destination"
        continue
    }

    $Parent = Split-Path -Parent $Destination
    [IO.Directory]::CreateDirectory($Parent) | Out-Null
    if ($Action -eq 'update') {
        $Stamp = Get-Date -Format 'yyyyMMddHHmmss'
        $Backup = "$Destination.backup-$Stamp"
        $Suffix = 0
        while (Test-Path -LiteralPath $Backup) {
            $Suffix++
            $Backup = "$Destination.backup-$Stamp-$Suffix"
        }
        Copy-Item -LiteralPath $Destination -Destination $Backup -Recurse
        Write-Output "Backup created: $Backup"
    } else {
        [IO.Directory]::CreateDirectory($Destination) | Out-Null
    }

    foreach ($Relative in $Files) {
        $Installed = Join-Path $Destination $Relative
        [IO.Directory]::CreateDirectory((Split-Path -Parent $Installed)) | Out-Null
        Copy-Item -LiteralPath (Join-Path $SourceDir $Relative) -Destination $Installed -Force
    }

    $ManifestPath = Join-Path $Destination '.github-wrapped-manifest'
    $ManifestTemp = "$ManifestPath.tmp-$PID"
    $ManifestLines = foreach ($Relative in $Files) {
        $Hash = (Get-FileHash -LiteralPath (Join-Path $Destination $Relative) -Algorithm SHA256).Hash.ToLowerInvariant()
        "$Hash`t$Relative"
    }
    [IO.File]::WriteAllText($ManifestTemp, (($ManifestLines -join "`n") + "`n"), [Text.UTF8Encoding]::new($false))
    Move-Item -LiteralPath $ManifestTemp -Destination $ManifestPath -Force
    [IO.File]::WriteAllText((Join-Path $Destination '.github-wrapped-install'), "github-wrapped-install $Version`n", [Text.UTF8Encoding]::new($false))
    Write-Output "Installed $($Entry.Name): $Destination"
}
