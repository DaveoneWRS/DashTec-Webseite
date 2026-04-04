Add-Type -AssemblyName System.Drawing

$inputPath = "assets\logo\logo-original.png"
$img = [System.Drawing.Bitmap]::FromFile($inputPath)

$colors = @{}

# Sample pixels grid
for ($x = 0; $x -lt $img.Width; $x += 4) {
    for ($y = 0; $y -lt $img.Height; $y += 4) {
        $pixel = $img.GetPixel($x, $y)
        # Group similar colors slightly by rounding
        $r = [Math]::Round($pixel.R / 10) * 10
        $g = [Math]::Round($pixel.G / 10) * 10
        $b = [Math]::Round($pixel.B / 10) * 10
        
        $key = "$r,$g,$b"
        if (!$colors.ContainsKey($key)) {
            $colors[$key] = 0
        }
        $colors[$key]++
    }
}

$colors.GetEnumerator() | Sort-Object Value -Descending | Select-Object -First 20 | ForEach-Object {
    Write-Host "Color: $($_.Key) Count: $($_.Value)"
}

$img.Dispose()
