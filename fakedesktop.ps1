Start-Sleep 2
Add-Type -AssemblyName System.Windows.Forms,System.Drawing
# Sauvegarder le wallpaper actuel
$cur = (Get-ItemProperty 'HKCU:\Control Panel\Desktop' -Name Wallpaper).Wallpaper
$cur | Out-File "$env:TEMP\orig_wp.txt"
# Screenshot du bureau
$s = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
$b = New-Object System.Drawing.Bitmap($s.Width,$s.Height)
$g = [System.Drawing.Graphics]::FromImage($b)
$g.CopyFromScreen($s.Location,[System.Drawing.Point]::Empty,$s.Size)
$p = "$env:TEMP\fakedesktop.bmp"
$b.Save($p)
$g.Dispose(); $b.Dispose()
# Mettre le screenshot en fond d'ecran
$wp = Add-Type -MemberDefinition '[DllImport("user32.dll",CharSet=CharSet.Auto)]public static extern int SystemParametersInfo(int a,int b,string c,int d);' -Name 'WP' -PassThru
$wp::SystemParametersInfo(0x14,0,$p,3)
# Cacher les icones du bureau via registre
Set-ItemProperty "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name HideIcons -Value 1
# Redemarrer le shell proprement
Stop-Process -Name explorer -Force
Start-Sleep 2
Start-Process "$env:WINDIR\explorer.exe"
