Add-Type -AssemblyName System.Drawing
$assetsDir = "c:\Users\Vansh\Downloads\Srij\assets"
$outputFile = "C:\Users\Vansh\.gemini\antigravity\brain\11a00976-f34a-414d-931d-49693a8ebd43\scratch\base64_cliparts.json"

$cliparts = @{
    couple = [Convert]::ToBase64String([IO.File]::ReadAllBytes("$assetsDir\couple_clipart.png"))
    vansh = [Convert]::ToBase64String([IO.File]::ReadAllBytes("$assetsDir\vansh_clipart.png"))
    srijita = [Convert]::ToBase64String([IO.File]::ReadAllBytes("$assetsDir\srijita_clipart.png"))
}

$cliparts | ConvertTo-Json -Depth 4 | Out-File -FilePath $outputFile -Encoding utf8
Write-Output "Encoded cliparts saved successfully!"
