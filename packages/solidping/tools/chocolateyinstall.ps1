$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/fclairamb/solidping/releases/download/v0.64.0/solidping-windows-amd64.zip'
  checksum64     = '80f54fdaac8bd3bb395437e4de7a065a6e09afd35bc6c8c492106ec6b3e33559'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
