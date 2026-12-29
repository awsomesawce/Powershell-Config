# Rewrite of the Powershell profile

# Environment Variables
$env:POWERSHELL_TELEMETRY_OPTOUT = 1
$env:PAGER = "less"
$env:PATH = "$env:USERPROFILE/bin;$env:PATH"

# Edit PSModulePath
$myModulesPath = Join-Path $PSScriptRoot 'MyModules'
$modulePathEntries = $env:PSModulePath -split [regex]::Escape([string][IO.Path]::PathSeparator)
if ($modulePathEntries -notcontains $myModulesPath) {
    $env:PSModulePath = @(
        $myModulesPath
        $env:PSModulePath
    ) -join [IO.Path]::PathSeparator
}

# Moved Get-InstalledThemes to MyUtils module

$Script:msyslocation = "$env:USERPROFILE\scoop\apps\msys2\current"

Set-Alias -Name msysshell -Value "$msyslocation\msys2_shell.cmd" -Description "msys2_shell.cmd alias"

Set-Alias chtsh $env:USERPROFILE\Documents\BASICS\getChtsh.ps1 `
    -Description "Chtsh function"

# TODO: Move module to $env:PSModulePath
$searchToolsManifest = "$env:USERPROFILE/Documents/BASICS/SearchTools/SearchTools.psd1"
if (Test-Path $searchToolsManifest) {
    Import-Module $searchToolsManifest
}
else {
    Write-Verbose "SearchTools manifest not found: $searchToolsManifest"
}

Set-Alias g git -Description "Super short git invokation ftw.  1/3 the length!"

# Extra completions - disable if shell startup is slow
#(&mise activate pwsh) | out-string | Invoke-Expression
if (Get-Command gh -ErrorAction Ignore) {
    (&gh completion --shell powershell) | out-string | Invoke-Expression
}
#(&mise completions pwsh) | out-string | Invoke-Expression
#(&aube completion powershell) | out-string | Invoke-Expression

# Prompt
if (Get-Command oh-my-posh -ErrorAction Ignore) {
    oh-my-posh init pwsh --config 'tokyonight_storm' |
        Invoke-Expression
}
