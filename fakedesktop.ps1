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
# Cacher les icones du bureau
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
