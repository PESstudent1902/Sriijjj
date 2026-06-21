# Load the base64 cliparts JSON
$jsonPath = "C:\Users\Vansh\.gemini\antigravity\brain\11a00976-f34a-414d-931d-49693a8ebd43\scratch\base64_cliparts.json"
if (-not (Test-Path $jsonPath)) {
    Write-Error "JSON not found: $jsonPath"
    exit
}

$cliparts = Get-Content -Raw -Path $jsonPath | ConvertFrom-Json
$base64Couple = $cliparts.couple

# Read game.js
$gameJsPath = "c:\Users\Vansh\Downloads\Srij\game.js"
$content = [IO.File]::ReadAllText($gameJsPath)

# Regex to find const BASE64_COUPLE = "..."
$pattern = 'const BASE64_COUPLE = "[^"]+";'
$replacement = 'const BASE64_COUPLE = "data:image/png;base64,' + $base64Couple + '";'

if ($content -match $pattern) {
    $content = $content -replace $pattern, $replacement
    [IO.File]::WriteAllText($gameJsPath, $content)
    Write-Output "Clipart injected successfully into game.js!"
} else {
    Write-Error "Could not find BASE64_COUPLE pattern in game.js"
}
