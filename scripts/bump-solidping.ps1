# Updates packages/solidping to the latest fclairamb/solidping release.
# Sets the step output "changed" to true when the package was bumped.
$ErrorActionPreference = 'Stop'

$pkgDir  = Join-Path $PSScriptRoot '..\packages\solidping'
$nuspec  = Join-Path $pkgDir 'solidping.nuspec'
$install = Join-Path $pkgDir 'tools\chocolateyinstall.ps1'
$asset   = 'solidping-windows-amd64.zip'

$release = Invoke-RestMethod -Uri 'https://api.github.com/repos/fclairamb/solidping/releases/latest' `
  -Headers @{ Authorization = "Bearer $env:GH_TOKEN"; 'User-Agent' = 'chocolatey-packages-bump' }
$tag = $release.tag_name
$version = $tag.TrimStart('v')

[xml]$xml = Get-Content $nuspec
$current = $xml.package.metadata.version
if ($current -eq $version) {
  Write-Host "solidping is up to date ($version)"
  exit 0
}

$base = "https://github.com/fclairamb/solidping/releases/download/$tag"
$sums = (Invoke-WebRequest -Uri "$base/solidping-checksums.txt" -UseBasicParsing).Content
if ($sums -is [byte[]]) { $sums = [Text.Encoding]::UTF8.GetString($sums) }
$line = $sums -split "`n" | Where-Object { $_.Trim() -match "\s$([regex]::Escape($asset))$" } | Select-Object -First 1
if (-not $line) { throw "No checksum for $asset in $tag" }
$checksum = ($line.Trim() -split '\s+')[0].ToLower()
if ($checksum -notmatch '^[0-9a-f]{64}$') { throw "Bad checksum '$checksum'" }

$n = Get-Content $nuspec -Raw
$n = $n -replace '<version>[^<]+</version>', "<version>$version</version>"
$n = $n -replace '<releaseNotes>[^<]+</releaseNotes>', "<releaseNotes>https://github.com/fclairamb/solidping/releases/tag/$tag</releaseNotes>"
[IO.File]::WriteAllText((Resolve-Path $nuspec), $n)

$i = Get-Content $install -Raw
$i = $i -replace "url64bit\s*=\s*'[^']+'", "url64bit       = '$base/$asset'"
$i = $i -replace "checksum64\s*=\s*'[^']+'", "checksum64     = '$checksum'"
[IO.File]::WriteAllText((Resolve-Path $install), $i)

Write-Host "solidping bumped from $current to $version"
if ($env:GITHUB_OUTPUT) {
  "changed=true" | Out-File -FilePath $env:GITHUB_OUTPUT -Append -Encoding utf8
  "version=$version" | Out-File -FilePath $env:GITHUB_OUTPUT -Append -Encoding utf8
}
