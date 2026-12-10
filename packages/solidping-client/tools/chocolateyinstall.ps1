$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/fclairamb/solidping/releases/download/v0.67.0/sp-windows-amd64.zip'
  checksum64     = 'ccea77a508581f74ef99d6416965c9566e92efda33995376e3dba37be8753d08'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
