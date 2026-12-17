$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/fclairamb/solidping/releases/download/v0.70.0/sp-windows-amd64.zip'
  checksum64     = '53a36ab5741c2608a7230ecfab2e4c0526b4c55dcaaf99ffcb6e33d4c638227a'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
