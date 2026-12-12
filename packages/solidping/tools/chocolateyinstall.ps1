$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/fclairamb/solidping/releases/download/v0.68.0/solidping-windows-amd64.zip'
  checksum64     = '8b42e60bed00f58c959b577eddc9647974f97805e3a9c377b7f5a53cf7ccb96e'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
