Add-Type -AssemblyName System.Drawing
$bmp = [System.Drawing.Image]::FromFile("c:\Users\Vansh\Downloads\Srij\assets\media1.png")

# Vansh Crop
$vBmp = New-Object System.Drawing.Bitmap(80, 80)
$vg = [System.Drawing.Graphics]::FromImage($vBmp)
$vg.DrawImage($bmp, (New-Object System.Drawing.Rectangle(0,0,80,80)), (New-Object System.Drawing.Rectangle(85,240,80,80)), [System.Drawing.GraphicsUnit]::Pixel)
$vg.Dispose()
$vBmp.Save("C:\Users\Vansh\.gemini\antigravity\brain\11a00976-f34a-414d-931d-49693a8ebd43\vansh_perfect.png", [System.Drawing.Imaging.ImageFormat]::Png)
$vBmp.Dispose()

# Srijita Crop
$sBmp = New-Object System.Drawing.Bitmap(80, 80)
$sg = [System.Drawing.Graphics]::FromImage($sBmp)
$sg.DrawImage($bmp, (New-Object System.Drawing.Rectangle(0,0,80,80)), (New-Object System.Drawing.Rectangle(140,240,80,80)), [System.Drawing.GraphicsUnit]::Pixel)
$sg.Dispose()
$sBmp.Save("C:\Users\Vansh\.gemini\antigravity\brain\11a00976-f34a-414d-931d-49693a8ebd43\srijita_perfect.png", [System.Drawing.Imaging.ImageFormat]::Png)
$sBmp.Dispose()

$bmp.Dispose()
Write-Output "Perfect test crops saved successfully!"
