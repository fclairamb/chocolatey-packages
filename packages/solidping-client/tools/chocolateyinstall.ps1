$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/fclairamb/solidping/releases/download/v0.66.0/sp-windows-amd64.zip'
  checksum64     = '0bd0b1a44ddb438edabc4fb8f71132dee7538555bbc41e10de1d912fc665fd05'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
