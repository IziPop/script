Add-Type @"
using System.Runtime.InteropServices;
public class W{[DllImport("user32.dll",CharSet=CharSet.Auto)]public static extern int SystemParametersInfo(int a,int b,string c,int d);}
"@
# Restaurer le wallpaper original
$f = "$env:TEMP\orig_wp.txt"
if(Test-Path $f){$wp = Get-Content $f; [W]::SystemParametersInfo(0x14,0,$wp,3)}
# Remettre les icones du bureau
$r = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"
Set-ItemProperty $r -Name HideIcons -Value 0
Stop-Process -Name explorer -Force
Start-Sleep 1
Start-Process explorer
