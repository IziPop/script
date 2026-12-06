$code = '[DllImport("user32.dll")] public static extern bool SystemParametersInfo(uint a, uint b, IntPtr c, uint d);'
$t = Add-Type -MemberDefinition $code -Name 'C' -PassThru
$t::SystemParametersInfo(0x0057, 0, [IntPtr]::Zero, 0)
