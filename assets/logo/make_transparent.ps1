Add-Type -AssemblyName System.Drawing

$inputFile = "assets\logo\logo-original.png"
$outputFile = "assets\logo\logo-transparent.png"
$tolerance = 10 

$img = [System.Drawing.Bitmap]::FromFile($inputFile)
$bgColor = $img.GetPixel(0, 0)

Write-Host "Background Color detected: R=$($bgColor.R) G=$($bgColor.G) B=$($bgColor.B)"

$img.MakeTransparent($bgColor)

$img.Save($outputFile, [System.Drawing.Imaging.ImageFormat]::Png)
$img.Dispose()

Write-Host "Saved transparent image to $outputFile"
