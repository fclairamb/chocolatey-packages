$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/fclairamb/solidping/releases/download/v0.69.0/sp-windows-amd64.zip'
  checksum64     = '18741cc8a1ab721a7e96ac38cbf53bad2cc2b4f1dddccbae6f38c98a5e6243dc'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
