$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/fclairamb/solidping/releases/download/v0.64.0/sp-windows-amd64.zip'
  checksum64     = '2bfa7911172a02d64321ba69ac63934c3cf737c1dad79cc7276f69c08e2c13e4'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
