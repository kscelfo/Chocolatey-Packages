# Bootstrap the NuGet provider for PowerShellGet
if (-not (Get-PackageProvider -Name NuGet -ListAvailable -ErrorAction SilentlyContinue)) {
    Write-Host "Installing NuGet provider for PowerShellGet..."
    Install-PackageProvider -Name NuGet -MinimumVersion 2.8.5.208 -Force
}

# Bootstrap InvokeBuild module
if (-not (Get-Module -Name InvokeBuild -ListAvailable)) {
    Install-Module -Name InvokeBuild -Force -Scope CurrentUser
}

# Import the module
Import-Module InvokeBuild

# Run Invoke-Build with parameters
Invoke-Build -File "$PSScriptRoot/.build.ps1" @args