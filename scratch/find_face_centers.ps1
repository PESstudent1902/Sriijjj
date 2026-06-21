Add-Type -AssemblyName System.Drawing
$filePath = "c:\Users\Vansh\Downloads\Srij\assets\media1.png"
if (-not (Test-Path $filePath)) {
    Write-Error "File not found: $filePath"
    exit
}

$bmp = [System.Drawing.Image]::FromFile($filePath)
$width = $bmp.Width
$height = $bmp.Height

Write-Output "Image size: ${width}x${height}"

# Sliding window of 80x80
$winSize = 80
$results = @()

# We will scan from y=100 to y=550 (faces won't be at the very top or bottom)
# and x=0 to x=(310-80)=230
for ($y = 100; $y -le ($height - $winSize); $y += 10) {
    for ($x = 0; $x -le ($width - $winSize); $x += 10) {
        $skinCount = 0
        $hairCount = 0
        
        # Crop region to analyze
        for ($cy = 0; $cy -lt $winSize; $cy += 2) {
            for ($cx = 0; $cx -lt $winSize; $cx += 2) {
                $p = $bmp.GetPixel($x + $cx, $y + $cy)
                
                # Skin tone detection:
                if ($p.R -gt 140 -and $p.G -gt 95 -and $p.B -gt 75 -and $p.R -gt $p.G -and $p.G -gt $p.B -and ($p.R - $p.B) -gt 15) {
                    $skinCount++
                }
                # Dark hair/glasses detection:
                if ($p.R -lt 70 -and $p.G -lt 70 -and $p.B -lt 70) {
                    $hairCount++
                }
            }
        }
        
        $skinPct = ($skinCount / 1600) * 100
        $hairPct = ($hairCount / 1600) * 100
        
        $results += [PSCustomObject]@{
            X = $x
            Y = $y
            Skin = $skinPct
            Hair = $hairPct
            Score = $skinPct * $hairPct
        }
    }
}

$bmp.Dispose()

# Top 10 by Skin density
Write-Output "--- Top 10 by Skin % ---"
$results | Sort-Object -Property Skin -Descending | Select-Object -First 10 | ForEach-Object {
    Write-Output "x=$($_.X), y=$($_.Y): Skin=$($_.Skin)%, Hair=$($_.Hair)%, Score=$($_.Score)"
}

# Top 10 by Score (balanced skin & hair/glasses - typical for face with hair)
Write-Output "--- Top 10 by Score (Skin * Hair) ---"
$results | Sort-Object -Property Score -Descending | Select-Object -First 10 | ForEach-Object {
    Write-Output "x=$($_.X), y=$($_.Y): Skin=$($_.Skin)%, Hair=$($_.Hair)%, Score=$($_.Score)"
}
