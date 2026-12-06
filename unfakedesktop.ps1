# Restaurer le wallpaper original
$wp = Add-Type -MemberDefinition '[DllImport("user32.dll",CharSet=CharSet.Auto)]public static extern int SystemParametersInfo(int a,int b,string c,int d);' -Name 'WP' -PassThru
$f = "$env:TEMP\orig_wp.txt"
if(Test-Path $f){$w = (Get-Content $f).Trim(); if($w){$wp::SystemParametersInfo(0x14,0,$w,3)}}
# Remettre les icones du bureau
Set-ItemProperty "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name HideIcons -Value 0
# Redemarrer le shell proprement
Stop-Process -Name explorer -Force
Start-Sleep 2
Start-Process "$env:WINDIR\explorer.exe"
