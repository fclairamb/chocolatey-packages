$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/fclairamb/solidping/releases/download/v0.72.0/solidping-windows-amd64.zip'
  checksum64     = 'd0f2c484452c6af694837cd4fdd311b3b4c2e37e666b5b1cc3c09072455d1dba'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
