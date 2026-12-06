$code = @'
[DllImport("user32.dll")] public static extern IntPtr CreateCursor(IntPtr hInst, int xH, int yH, int w, int h, byte[] andP, byte[] xorP);
[DllImport("user32.dll")] public static extern bool SetSystemCursor(IntPtr hcur, uint id);
[DllImport("user32.dll")] public static extern IntPtr CopyIcon(IntPtr hIcon);
'@
$t = Add-Type -MemberDefinition $code -Name 'C' -PassThru
$and = [byte[]]@(0xFF)
$xor = [byte[]]@(0x00)
$ids = @(32512,32513,32514,32515,32516,32631,32640,32641,32642,32643,32644,32645,32646,32648,32649,32650,32651)
foreach($id in $ids) {
    $cur = $t::CreateCursor([IntPtr]::Zero, 0, 0, 1, 1, $and, $xor)
    $copy = $t::CopyIcon($cur)
    $t::SetSystemCursor($copy, $id)
}
