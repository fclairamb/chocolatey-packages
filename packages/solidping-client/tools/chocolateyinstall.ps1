$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/fclairamb/solidping/releases/download/v0.65.0/sp-windows-amd64.zip'
  checksum64     = '920aff2f26a78b3e6d1a4f6d4bfe19b1f107ef84ab7b87550530f91cbbf26ac8'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
