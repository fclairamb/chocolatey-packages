$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/fclairamb/solidping/releases/download/v0.66.0/solidping-windows-amd64.zip'
  checksum64     = '42f13945edd38417dd5a90ecebd38c003dda50772563316a9a91a184e01b0990'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
