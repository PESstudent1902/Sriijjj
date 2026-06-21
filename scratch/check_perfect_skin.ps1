Add-Type -AssemblyName System.Drawing
$b1 = [System.Drawing.Bitmap]::FromFile("C:\Users\Vansh\.gemini\antigravity\brain\11a00976-f34a-414d-931d-49693a8ebd43\vansh_perfect.png")
$s1 = 0
for ($y=0; $y -lt 80; $y++) {
    for ($x=0; $x -lt 80; $x++) {
        $p=$b1.GetPixel($x,$y)
        if ($p.R -gt 150 -and $p.G -gt 110 -and $p.B -gt 90 -and $p.R -gt $p.G -and $p.G -gt $p.B) {
            $s1++
        }
    }
}
$b1.Dispose()

$b2 = [System.Drawing.Bitmap]::FromFile("C:\Users\Vansh\.gemini\antigravity\brain\11a00976-f34a-414d-931d-49693a8ebd43\srijita_perfect.png")
$s2 = 0
for ($y=0; $y -lt 80; $y++) {
    for ($x=0; $x -lt 80; $x++) {
        $p=$b2.GetPixel($x,$y)
        if ($p.R -gt 150 -and $p.G -gt 110 -and $p.B -gt 90 -and $p.R -gt $p.G -and $p.G -gt $p.B) {
            $s2++
        }
    }
}
$b2.Dispose()

Write-Output ("Vansh Perfect Skin={0}%, Srijita Perfect Skin={1}%" -f (($s1/6400)*100), (($s2/6400)*100))
