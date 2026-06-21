Add-Type -AssemblyName System.Drawing
$bmp = [System.Drawing.Image]::FromFile("c:\Users\Vansh\Downloads\Srij\assets\media1.png")
for ($y=200; $y -le 320; $y+=10) {
    for ($x=60; $x -le 120; $x+=10) {
        $s=0
        $h=0
        for ($cy=0; $cy -lt 80; $cy+=2) {
            for ($cx=0; $cx -lt 80; $cx+=2) {
                $p=$bmp.GetPixel($x+$cx,$y+$cy)
                if ($p.R -gt 140 -and $p.G -gt 95 -and $p.B -gt 75 -and $p.R -gt $p.G -and $p.G -gt $p.B -and ($p.R-$p.B) -gt 15) {
                    $s++
                }
                if ($p.R -lt 70 -and $p.G -lt 70 -and $p.B -lt 70) {
                    $h++
                }
            }
        }
        $skinPct = ($s/1600)*100
        $hairPct = ($h/1600)*100
        $score = $skinPct * $hairPct
        Write-Output ("x={0}, y={1}: Skin={2}%, Hair={3}%, Score={4}" -f $x, $y, $skinPct, $hairPct, $score)
    }
}
$bmp.Dispose()
