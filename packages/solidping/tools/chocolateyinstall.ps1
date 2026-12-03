$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/fclairamb/solidping/releases/download/v0.62.1/solidping-windows-amd64.zip'
  checksum64     = '09a5665db85860c6bf86104378a0a2945252d44a20d54387796f42e74943be59'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
