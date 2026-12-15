param(
    [string]$Target,
    [switch]$All,
    [switch]$DryRun,
    [switch]$Help
)

$ErrorActionPreference = 'Stop'

function Show-Usage {
    @'
Usage: uninstall.ps1 -Target copilot|claude|codex|SKILLS_DIR [-DryRun]
       uninstall.ps1 -All [-DryRun]

Remove unchanged files from a marked installation only.
Modified and untracked files are preserved.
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

$AllowedPath = '^(SKILL\.md|agents/openai\.yaml|references/[A-Za-z0-9._-]+\.md)$'
foreach ($Entry in $Targets) {
    $Destination = Join-Path $Entry.Base 'github-wrapped'
    if (-not (Test-Path -LiteralPath $Destination -PathType Container)) {
        Write-Output "Not installed: $Destination"
        continue
    }
    if ((Get-Item -LiteralPath $Destination).Attributes -band [IO.FileAttributes]::ReparsePoint) {
        Stop-WithError "Refusing symlink target: $Destination"
    }

    $Marker = Join-Path $Destination '.github-wrapped-install'
    $Manifest = Join-Path $Destination '.github-wrapped-manifest'
    if (-not (Test-Path -LiteralPath $Marker -PathType Leaf) -or
        ((Get-Item -LiteralPath $Marker -ErrorAction SilentlyContinue).Attributes -band [IO.FileAttributes]::ReparsePoint) -or
        (Get-Content -LiteralPath $Marker -TotalCount 1) -notmatch '^github-wrapped-install [0-9]+\.[0-9]+\.[0-9]+$') {
        Stop-WithError "No valid GitHub Wrapped marker at '$Destination'."
    }
    if (-not (Test-Path -LiteralPath $Manifest -PathType Leaf) -or
        ((Get-Item -LiteralPath $Manifest -ErrorAction SilentlyContinue).Attributes -band [IO.FileAttributes]::ReparsePoint)) {
        Stop-WithError "Missing or invalid install manifest at '$Destination'."
    }

    $Entries = @()
    foreach ($Line in Get-Content -LiteralPath $Manifest) {
        $Parts = $Line -split "`t", 2
        if ($Parts.Count -ne 2 -or $Parts[0] -notmatch '^[a-fA-F0-9]{64}$' -or
            $Parts[1] -notmatch $AllowedPath) {
            Stop-WithError "Invalid or unsafe path in manifest at '$Destination'."
        }
        $Entries += @{ Hash = $Parts[0]; Relative = $Parts[1] }
    }
    if ($Entries.Count -eq 0) {
        Stop-WithError "Empty manifest at '$Destination'."
    }

    foreach ($ManifestEntry in $Entries) {
        $Path = Join-Path $Destination $ManifestEntry.Relative
        $Parent = Split-Path -Parent $Path
        while ($Parent -and $Parent.StartsWith($Destination, [StringComparison]::OrdinalIgnoreCase)) {
            if ((Test-Path -LiteralPath $Parent) -and
                ((Get-Item -LiteralPath $Parent).Attributes -band [IO.FileAttributes]::ReparsePoint)) {
                Stop-WithError "Refusing symlinked managed directory: $Parent"
            }
            if ($Parent -eq $Destination) { break }
            $Parent = Split-Path -Parent $Parent
        }
        if ((Test-Path -LiteralPath $Path) -and
            ((Get-Item -LiteralPath $Path).Attributes -band [IO.FileAttributes]::ReparsePoint)) {
            Stop-WithError "Refusing symlinked managed file: $Path"
        }
    }

    $ModifiedPaths = @()
    foreach ($ManifestEntry in $Entries) {
        $Path = Join-Path $Destination $ManifestEntry.Relative
        if (-not (Test-Path -LiteralPath $Path)) { continue }
        if (Test-Path -LiteralPath $Path -PathType Leaf) {
            $CurrentHash = (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash
            if ($CurrentHash -ne $ManifestEntry.Hash) {
                $ModifiedPaths += $Path
            }
        }
    }

    if ($ModifiedPaths.Count -gt 0) {
        foreach ($Path in $ModifiedPaths) { Write-Output "Preserving modified file: $Path" }
        Write-Output "No files removed; restore or back up modified files first: $Destination"
        continue
    }

    foreach ($ManifestEntry in $Entries) {
        $Path = Join-Path $Destination $ManifestEntry.Relative
        if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) { continue }
        if ($DryRun) {
            Write-Output "Would remove: $Path"
        } else {
            Remove-Item -LiteralPath $Path
            Write-Output "Removed: $Path"
        }
    }

    if ($DryRun) {
        Write-Output "Would remove install marker and manifest: $Destination"
        continue
    }

    Remove-Item -LiteralPath $Manifest, $Marker -Force
    foreach ($Directory in @((Join-Path $Destination 'references'), (Join-Path $Destination 'agents'), $Destination)) {
        try { [IO.Directory]::Delete($Directory, $false) } catch [IO.IOException] { }
    }
    Write-Output "Uninstalled $($Entry.Name): $Destination"
}
