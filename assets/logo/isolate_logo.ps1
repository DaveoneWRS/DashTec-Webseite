Add-Type -AssemblyName System.Drawing

$inputFile = "assets\logo\logo-original.png"
$outputFile = "assets\logo\logo-clean.png"

$img = [System.Drawing.Bitmap]::FromFile($inputFile)
$newImg = New-Object System.Drawing.Bitmap($img.Width, $img.Height)

# Threshold for "brightness" to consider it Foreground (Text/Icon)
# Dark background is around 20,30,30 (Sum ~80)
# We want to keep things significantly brighter.
$threshold = 150 # Sum of R+G+B

for ($x = 0; $x -lt $img.Width; $x++) {
    for ($y = 0; $y -lt $img.Height; $y++) {
        $pixel = $img.GetPixel($x, $y)
        $sum = [int]$pixel.R + [int]$pixel.G + [int]$pixel.B
        
        if ($sum -gt $threshold) {
            # Keep distinct foreground pixels
            $newImg.SetPixel($x, $y, $pixel)
        }
        else {
            # Make background/dark patterns transparent
            $newImg.SetPixel($x, $y, [System.Drawing.Color]::Transparent)
        }
    }
}

$newImg.Save($outputFile, [System.Drawing.Imaging.ImageFormat]::Png)
$img.Dispose()
$newImg.Dispose()

Write-Host "Created cleaned logo at $outputFile"
