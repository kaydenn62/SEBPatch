$ErrorActionPreference = 'Stop'
$app = 'C:\Program Files\SafeExamBrowser\Application'
$built = Join-Path $PSScriptRoot 'config-fix\bin\Release\net48\SafeExamBrowser.Configuration.dll'
$resolve = [ResolveEventHandler] {
    param($sender, $args)
    $name = ([Reflection.AssemblyName]::new($args.Name)).Name + '.dll'
    $candidate = Join-Path $app $name
    if (Test-Path -LiteralPath $candidate) { return [Reflection.Assembly]::LoadFrom($candidate) }
    return $null
}
[AppDomain]::CurrentDomain.add_AssemblyResolve($resolve)
try {
    $assembly = [Reflection.Assembly]::LoadFrom($built)
    $settingsAssembly = [Reflection.Assembly]::LoadFrom((Join-Path $app 'SafeExamBrowser.Settings.dll'))
    $settingsType = $settingsAssembly.GetType('SafeExamBrowser.Settings.AppSettings', $true)
    $settings = [Activator]::CreateInstance($settingsType)
    $securityType = $assembly.GetType('SafeExamBrowser.Configuration.ConfigurationData.DataMapping.SecurityDataMapper', $true)
    $securityMapper = [Runtime.Serialization.FormatterServices]::GetUninitializedObject($securityType)
    $securityMethod = $securityType.GetMethod('MapKioskMode', [Reflection.BindingFlags]'NonPublic,Instance')
    $config = [Collections.Generic.Dictionary[string,object]]::new()
    $config['createNewDesktop'] = $true
    $config['killExplorerShell'] = $true
    $securityMethod.Invoke($securityMapper, @($config, $settings)) | Out-Null
    if ($settings.Security.KioskMode.ToString() -ne 'None') { throw "Kiosk mode is $($settings.Security.KioskMode)" }

    $inputType = $assembly.GetType('SafeExamBrowser.Configuration.ConfigurationData.DataMapping.InputDataMapper', $true)
    $inputMapper = [Runtime.Serialization.FormatterServices]::GetUninitializedObject($inputType)
    foreach ($case in @(
        @('MapEnableAltTab', 'Keyboard', 'AllowAltTab'),
        @('MapEnableSystemKey', 'Keyboard', 'AllowSystemKey'),
        @('MapEnableRightMouseButton', 'Mouse', 'AllowRightButton')
    )) {
        $method = $inputType.GetMethod($case[0], [Reflection.BindingFlags]'NonPublic,Instance')
        $method.Invoke($inputMapper, @($settings, $false)) | Out-Null
        if (-not $settings.($case[1]).($case[2])) { throw "$($case[2]) is false" }
    }
    Write-Output 'PASS: kiosk None; Alt+Tab, system key, right mouse allowed when configuration requests blocking.'
}
finally {
    [AppDomain]::CurrentDomain.remove_AssemblyResolve($resolve)
}
