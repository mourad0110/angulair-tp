Add-Type -AssemblyName System.Drawing

$bitmap = New-Object System.Drawing.Bitmap(200, 200)
$graphics = [System.Drawing.Graphics]::FromImage($bitmap)
$graphics.Clear([System.Drawing.Color]::LightBlue)

$font = New-Object System.Drawing.Font('Arial', 24)
$brush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::DarkBlue)
$graphics.DrawString('LOGO', $font, $brush, 50, 85)

$bitmap.Save('src\assets\logo.png', [System.Drawing.Imaging.ImageFormat]::Png)

$graphics.Dispose()
$bitmap.Dispose()

Write-Host 'Logo created successfully at src\assets\logo.png'

