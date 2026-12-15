$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/fclairamb/solidping/releases/download/v0.69.2/solidping-windows-amd64.zip'
  checksum64     = '80b7d8b85be19e3567f6b21bf77e3041f7d0258c9cd4acc595a13ddd0ff05d17'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
