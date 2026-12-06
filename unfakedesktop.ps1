Add-Type @"
using System.Runtime.InteropServices;
public class W{
    [DllImport("user32.dll",CharSet=CharSet.Auto)]public static extern int SystemParametersInfo(int a,int b,string c,int d);
    [DllImport("user32.dll")]public static extern IntPtr FindWindow(string c,string w);
    [DllImport("user32.dll")]public static extern IntPtr FindWindowEx(IntPtr p,IntPtr a,string c,string w);
    [DllImport("user32.dll")]public static extern IntPtr SendMessage(IntPtr h,uint m,IntPtr w,IntPtr l);
}
"@
# Restaurer le wallpaper original
$f = "$env:TEMP\orig_wp.txt"
if(Test-Path $f){$wp = (Get-Content $f).Trim(); if($wp){[W]::SystemParametersInfo(0x14,0,$wp,3)}}
# Remettre les icones en envoyant un toggle au bureau
$pm = [W]::FindWindow("Progman","Program Manager")
$dv = [W]::FindWindowEx($pm,[IntPtr]::Zero,"SHELLDLL_DefView",$null)
if($dv -eq [IntPtr]::Zero){
    $wk=[IntPtr]::Zero
    while($true){
        $wk=[W]::FindWindowEx([IntPtr]::Zero,$wk,"WorkerW",$null)
        if($wk -eq [IntPtr]::Zero){break}
        $dv=[W]::FindWindowEx($wk,[IntPtr]::Zero,"SHELLDLL_DefView",$null)
        if($dv -ne [IntPtr]::Zero){break}
    }
}
if($dv -ne [IntPtr]::Zero){[W]::SendMessage($dv,0x0111,[IntPtr]0x7402,[IntPtr]::Zero)}
