# Restaurer le wallpaper original
$wp = Add-Type -MemberDefinition '[DllImport("user32.dll",CharSet=CharSet.Auto)]public static extern int SystemParametersInfo(int a,int b,string c,int d);' -Name 'WP' -PassThru
$f = "$env:TEMP\orig_wp.txt"
if(Test-Path $f){$w = (Get-Content $f).Trim(); if($w){$wp::SystemParametersInfo(0x14,0,$w,3)}}
# Remettre les icones du bureau
$dt = Add-Type -MemberDefinition @'
[DllImport("user32.dll")]public static extern IntPtr FindWindow(string c,string w);
[DllImport("user32.dll")]public static extern IntPtr FindWindowEx(IntPtr p,IntPtr a,string c,string w);
[DllImport("user32.dll")]public static extern IntPtr SendMessage(IntPtr h,uint m,IntPtr w,IntPtr l);
'@ -Name 'DT' -PassThru
$pm = $dt::FindWindow("Progman","Program Manager")
$dv = $dt::FindWindowEx($pm,[IntPtr]::Zero,"SHELLDLL_DefView",$null)
if($dv -eq [IntPtr]::Zero){
    $wk=[IntPtr]::Zero
    while($true){
        $wk=$dt::FindWindowEx([IntPtr]::Zero,$wk,"WorkerW",$null)
        if($wk -eq [IntPtr]::Zero){break}
        $dv=$dt::FindWindowEx($wk,[IntPtr]::Zero,"SHELLDLL_DefView",$null)
        if($dv -ne [IntPtr]::Zero){break}
    }
}
if($dv -ne [IntPtr]::Zero){$dt::SendMessage($dv,0x0111,[IntPtr]0x7402,[IntPtr]::Zero)}
