# Builds an unsigned .xpi for Firefox signing / local install (Dev Edition).
# Output: dist/ohio-aws-region-warning.xpi
# Uses forward slashes in archive paths (required by AMO; Compress-Archive uses backslashes).

$ErrorActionPreference = "Stop"
$Root = $PSScriptRoot
$Dist = Join-Path $Root "dist"
$Out = Join-Path $Dist "ohio-aws-region-warning.xpi"

$Entries = @(
    @{ Name = "manifest.json"; Path = Join-Path $Root "manifest.json" },
    @{ Name = "content.js"; Path = Join-Path $Root "content.js" },
    @{ Name = "icons/icon-16.png"; Path = Join-Path $Root "icons\icon-16.png" },
    @{ Name = "icons/icon-32.png"; Path = Join-Path $Root "icons\icon-32.png" },
    @{ Name = "icons/icon-48.png"; Path = Join-Path $Root "icons\icon-48.png" },
    @{ Name = "icons/icon-128.png"; Path = Join-Path $Root "icons\icon-128.png" }
)

foreach ($entry in $Entries) {
    if (-not (Test-Path $entry.Path)) {
        Write-Error "Missing required file: $($entry.Path)"
    }
}

New-Item -ItemType Directory -Path $Dist -Force | Out-Null
if (Test-Path $Out) {
    Remove-Item -Force $Out
}

Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$zip = [System.IO.Compression.ZipFile]::Open(
    $Out,
    [System.IO.Compression.ZipArchiveMode]::Create
)
try {
    foreach ($entry in $Entries) {
        [void][System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
            $zip,
            $entry.Path,
            $entry.Name,
            [System.IO.Compression.CompressionLevel]::Optimal
        )
    }
}
finally {
    $zip.Dispose()
}

Write-Host "Built: $Out"
