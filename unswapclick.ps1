$t = Add-Type -MemberDefinition '[DllImport("user32.dll")] public static extern bool SwapMouseButton(bool swap);' -Name 'M' -PassThru
$t::SwapMouseButton($false)
