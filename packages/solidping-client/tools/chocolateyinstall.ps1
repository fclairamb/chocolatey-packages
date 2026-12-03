$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/fclairamb/solidping/releases/download/v0.62.1/sp-windows-amd64.zip'
  checksum64     = 'a25e4c5cf79869906114cc66151932383e84903a26f7716b22c13e162253bb68'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
