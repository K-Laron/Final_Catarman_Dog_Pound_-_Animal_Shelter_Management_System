$files = Get-ChildItem -Path "c:\Users\TESS LARON\Desktop\dogpound" -Recurse -File
foreach ($file in $files) {
    if ($file.FullName -match "\\.git\\") { continue }
    try {
        $content = Get-Content -Path $file.FullName -Raw -ErrorAction SilentlyContinue
        if ($null -ne $content -and $content -match "<<<<<<< HEAD") {
            Write-Host "Fixing $($file.FullName)"
            # Regex to match the conflict block and keep the HEAD part
            # (?)ms enable multiline (for ^) and singleline (for . matches newline)
            # We match <<<<<<< HEAD, then capture content until =======, then ignore content until >>>>>>> hash
            $pattern = "(?ms)^<<<<<<< HEAD\s*(\r?\n|\r)(.*?)(\r?\n|\r)=======\s*(\r?\n|\r).*?(\r?\n|\r)>>>>>>> [a-f0-9]+"
            
            # The replacement is group 2 (the content of HEAD). 
            # Note: We need to be careful with group indices.
            # Group 1 is the newline after HEAD.
            # Group 2 is the content.
            # Group 3 is newline before =======.
            # Actually, simpler regex:
            # (?ms)^<<<<<<< HEAD\s*\r?\n(.*?)\r?\n=======\s*\r?\n.*?\r?\n>>>>>>> [a-f0-9]+
            
            $newContent = [Regex]::Replace($content, "(?ms)^<<<<<<< HEAD\s*\r?\n(.*?)\r?\n=======\s*\r?\n.*?\r?\n>>>>>>> [a-f0-9]+", '$1')
            
            Set-Content -Path $file.FullName -Value $newContent -NoNewline -Encoding UTF8
        }
    } catch {
        Write-Host "Error processing $($file.FullName): $_"
    }
}
Write-Host "Done."
