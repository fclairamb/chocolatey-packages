$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/fclairamb/solidping/releases/download/v0.69.0/solidping-windows-amd64.zip'
  checksum64     = '429f6e4c64f1c04d6b7c41cfd7f672ff4f77a3349e46b7d68a644a7f36375f67'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
