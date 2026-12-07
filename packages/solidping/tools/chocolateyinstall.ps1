$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/fclairamb/solidping/releases/download/v0.65.0/solidping-windows-amd64.zip'
  checksum64     = 'bab499f985de662f6cf44d5e9284374c24df4235a8e33b4e6d54839401d56b77'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
