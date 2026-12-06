# Restaurer le wallpaper original
$wp = Add-Type -MemberDefinition '[DllImport("user32.dll",CharSet=CharSet.Auto)]public static extern int SystemParametersInfo(int a,int b,string c,int d);' -Name 'WP' -PassThru
$f = "$env:TEMP\orig_wp.txt"
if(Test-Path $f){$w = (Get-Content $f).Trim(); if($w){$wp::SystemParametersInfo(0x14,0,$w,3)}}
# Supprimer la cle HideIcons (etat par defaut = icones visibles)
$r = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"
Remove-ItemProperty -Path $r -Name HideIcons -ErrorAction SilentlyContinue
# Redemarrer le shell
Stop-Process -Name explorer -Force
Start-Sleep 2
Start-Process "$env:WINDIR\explorer.exe"
