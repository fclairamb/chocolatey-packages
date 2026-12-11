$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/fclairamb/solidping/releases/download/v0.67.1/solidping-windows-amd64.zip'
  checksum64     = '1781a651fdddedc252271d75546ef5ddcf2c3d8798e39a6a72b5d6bdcd37515a'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
