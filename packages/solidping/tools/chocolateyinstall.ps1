$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/fclairamb/solidping/releases/download/v0.67.0/solidping-windows-amd64.zip'
  checksum64     = '7521c70f0cdcabb5c2ce6fb87dd5e233989509e0aa4ee5aa20e2f49d06a21f31'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
