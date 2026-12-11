$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/fclairamb/solidping/releases/download/v0.67.1/sp-windows-amd64.zip'
  checksum64     = 'fd9dd61ad68650c1609a5cc51f9fa724a9c45a6f85b7b8e9a4cc03a5a4d72de4'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
