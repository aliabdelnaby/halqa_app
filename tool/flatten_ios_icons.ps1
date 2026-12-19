# يزيل قناة الشفافية (alpha) من أيقونات iOS، لأن App Store يرفض أيقونة 1024 فيها alpha.
# التشغيل من جذر المشروع: powershell -File tool/flatten_ios_icons.ps1
Add-Type -AssemblyName System.Drawing
$dir = Join-Path $PSScriptRoot '..\ios\Runner\Assets.xcassets\AppIcon.appiconset'
Get-ChildItem $dir -Filter 'Icon-App-*.png' | ForEach-Object {
  $src = [System.Drawing.Image]::FromFile($_.FullName)
  $rgb = New-Object System.Drawing.Bitmap $src.Width, $src.Height, ([System.Drawing.Imaging.PixelFormat]::Format24bppRgb)
  $g = [System.Drawing.Graphics]::FromImage($rgb)
  $g.DrawImage($src, 0, 0, $src.Width, $src.Height)
  $g.Dispose(); $src.Dispose()
  $rgb.Save($_.FullName, [System.Drawing.Imaging.ImageFormat]::Png)
  $rgb.Dispose()
}
Write-Output 'done'
