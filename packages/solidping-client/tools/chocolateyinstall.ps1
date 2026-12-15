$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/fclairamb/solidping/releases/download/v0.69.2/sp-windows-amd64.zip'
  checksum64     = '73498013ff653c1ccc912fbc4206413f878f6a12c2eae3698e81f10165d66591'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
