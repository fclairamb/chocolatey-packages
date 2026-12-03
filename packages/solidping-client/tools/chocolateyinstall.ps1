$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/fclairamb/solidping/releases/download/v0.62.0/sp-windows-amd64.zip'
  checksum64     = 'da53ee93b62bc798df75fa0736dcec034e4a9da852b535c8e0a28b5114717e0b'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
