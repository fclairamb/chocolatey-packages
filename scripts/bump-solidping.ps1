# Updates every package built from fclairamb/solidping releases (solidping and
# solidping-client) to the latest release.
# SOLIDPING_TAG (e.g. v0.61.0) targets that release instead of the latest, and
# SOLIDPING_PACKAGE limits the update to one package id: the resubmit run of the
# workflow uses both to rebuild a version that is still in moderation.
# Sets the step outputs "changed" (true when a package was bumped), "version"
# and "packages" (the bumped package ids, comma-separated).
$ErrorActionPreference = 'Stop'

# Package id => [Windows asset, checksums file listing it]
$packages = [ordered]@{
  'solidping'        = @('solidping-windows-amd64.zip', 'solidping-checksums.txt')
  'solidping-client' = @('sp-windows-amd64.zip', 'sp-checksums.txt')
}

$releaseUrl = 'https://api.github.com/repos/fclairamb/solidping/releases/latest'
if ($env:SOLIDPING_TAG) {
  $releaseUrl = "https://api.github.com/repos/fclairamb/solidping/releases/tags/$env:SOLIDPING_TAG"
}
$release = Invoke-RestMethod -Uri $releaseUrl `
  -Headers @{ Authorization = "Bearer $env:GH_TOKEN"; 'User-Agent' = 'chocolatey-packages-bump' }
$tag = $release.tag_name
$version = $tag.TrimStart('v')
$base = "https://github.com/fclairamb/solidping/releases/download/$tag"

$bumped = @()
foreach ($id in $packages.Keys) {
  if ($env:SOLIDPING_PACKAGE -and $id -ne $env:SOLIDPING_PACKAGE) { continue }
  $asset, $checksums = $packages[$id]
  $pkgDir  = Join-Path $PSScriptRoot "..\packages\$id"
  $nuspec  = Join-Path $pkgDir "$id.nuspec"
  $install = Join-Path $pkgDir 'tools\chocolateyinstall.ps1'

  [xml]$xml = Get-Content $nuspec
  $current = $xml.package.metadata.version
  if ($current -eq $version) {
    Write-Host "$id is up to date ($version)"
    continue
  }

  $sums = (Invoke-WebRequest -Uri "$base/$checksums" -UseBasicParsing).Content
  if ($sums -is [byte[]]) { $sums = [Text.Encoding]::UTF8.GetString($sums) }
  $line = $sums -split "`n" | Where-Object { $_.Trim() -match "\s$([regex]::Escape($asset))$" } | Select-Object -First 1
  if (-not $line) { throw "No checksum for $asset in $checksums of $tag" }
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

  Write-Host "$id bumped from $current to $version"
  $bumped += $id
}

if ($bumped -and $env:GITHUB_OUTPUT) {
  "changed=true" | Out-File -FilePath $env:GITHUB_OUTPUT -Append -Encoding utf8
  "version=$version" | Out-File -FilePath $env:GITHUB_OUTPUT -Append -Encoding utf8
  "packages=$($bumped -join ', ')" | Out-File -FilePath $env:GITHUB_OUTPUT -Append -Encoding utf8
}
