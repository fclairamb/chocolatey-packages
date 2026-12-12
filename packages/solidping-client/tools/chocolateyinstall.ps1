$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/fclairamb/solidping/releases/download/v0.68.0/sp-windows-amd64.zip'
  checksum64     = 'dd386da95728556e3cdf1ad97f1fd4f3600dc2eb4a69b5e83bac36acc23e9610'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
