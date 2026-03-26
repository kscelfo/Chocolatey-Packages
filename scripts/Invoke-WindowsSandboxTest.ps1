# 1. Install Chocolatey inside the Sandbox
[System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072
Invoke-Expression ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))

# 2. Add Choco to the current session path
$env:Path += ";$env:ALLUSERSPROFILE\chocolatey\bin"

# 3. Build and Test your package
. $PSScriptRoot\..\build.ps1
