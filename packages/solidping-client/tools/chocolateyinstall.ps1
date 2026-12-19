$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/fclairamb/solidping/releases/download/v0.72.0/sp-windows-amd64.zip'
  checksum64     = '967791441c1e4dd29129ee2c193c4c132ae40fb85cae1e710ef5df52cff7a4aa'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
