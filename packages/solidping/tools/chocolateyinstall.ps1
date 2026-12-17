$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/fclairamb/solidping/releases/download/v0.70.0/solidping-windows-amd64.zip'
  checksum64     = 'ac94d0dc589d18a4da8727e11688ac507bf1095060656e320aad25481caa339c'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
