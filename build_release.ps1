<#
PowerShell build script: Creates a ZIP of the project into the dist/ folder
Excludes .git and dist directories
Usage: Open PowerShell in project root and run: .\build_release.ps1
#>

$timestamp = (Get-Date -Format "yyyyMMddHHmmss")
$dest = Join-Path -Path "dist" -ChildPath ("school-$timestamp.zip")

# Collect files excluding .git and dist
$files = Get-ChildItem -Path . -Recurse -File -ErrorAction SilentlyContinue |
    Where-Object { $_.FullName -notmatch '\\.git\\' -and $_.FullName -notmatch '\\dist\\' }

# Compress
if ($files.Count -eq 0) {
    Write-Error "No files found to archive."
    exit 1
}

$paths = $files | ForEach-Object { $_.FullName }
Compress-Archive -Path $paths -DestinationPath $dest -Force

Write-Output "Created $dest"