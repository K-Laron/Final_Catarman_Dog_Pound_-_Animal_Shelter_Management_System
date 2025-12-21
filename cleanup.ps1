$filesToMoveToScripts = @(
    "add_address_column.php",
    "add_preferences_column.php",
    "check_admin.php",
    "check_email_typo.php",
    "debug_adoptions.php",
    "fix_adoptions_data.php",
    "test_animals_db.php",
    "test_dashboard_api.php",
    "update_dates.php"
)

$filesToMoveToDocs = @(
    "structure.txt",
    "PROJECT_STRUCTURE.md"
)

New-Item -ItemType Directory -Force -Path "scripts"
New-Item -ItemType Directory -Force -Path "docs"

foreach ($file in $filesToMoveToScripts) {
    if (Test-Path $file) {
        Write-Host "Moving $file to scripts/"
        Move-Item -Path $file -Destination "scripts/" -Force
        
        # Update content for path fix
        $destPath = "scripts/$file"
        $content = Get-Content $destPath -Raw
        if ($content -match "['`"]Base path not found['`"]") {
            # no-op
        }
        
        # Simple heuristic replacement for the common pattern
        $newContent = $content.Replace("__DIR__ . '/backend'", "__DIR__ . '/../backend'")
        $newContent = $newContent.Replace("__DIR__ . '/../backend'", "__DIR__ . '/../backend'") # Prevent double fix if run twice? No, exact string match.
        
        # Also check for require 'backend/...' without __DIR__
        # $newContent = $newContent -replace "require_once 'backend/", "require_once '../backend/" 
        
        Set-Content -Path $destPath -Value $newContent -NoNewline -Encoding UTF8
    }
}

foreach ($file in $filesToMoveToDocs) {
    if (Test-Path $file) {
        Write-Host "Moving $file to docs/"
        Move-Item -Path $file -Destination "docs/" -Force
    }
}

# Remove empty folders
Get-ChildItem -Recurse -Directory | Where-Object { (Get-ChildItem $_.FullName).Count -eq 0 } | Remove-Item -Force -Verbose

Write-Host "Cleanup done."
