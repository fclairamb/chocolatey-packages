$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/fclairamb/solidping/releases/download/v0.61.0/solidping-windows-amd64.zip'
  checksum64     = 'ddba5958adf57d6ed358fec1052d61eca1b1fa2f92ec6dee9c33b32b736381a4'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
