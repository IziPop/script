Add-Type @"
using System.Runtime.InteropServices;
public class W{[DllImport("user32.dll",CharSet=CharSet.Auto)]public static extern int SystemParametersInfo(int a,int b,string c,int d);}
"@
# Restaurer le wallpaper original
$f = "$env:TEMP\orig_wp.txt"
if(Test-Path $f){$wp = (Get-Content $f).Trim(); if($wp){[W]::SystemParametersInfo(0x14,0,$wp,3)}}
# Remettre les icones du bureau
$r = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"
Remove-ItemProperty $r -Name HideIcons -ErrorAction SilentlyContinue
Set-ItemProperty $r -Name HideIcons -Value 0
taskkill /f /im explorer.exe | Out-Null
Start-Sleep 2
Start-Process explorer.exe
