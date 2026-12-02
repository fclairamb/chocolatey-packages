# chocolatey-packages

Chocolatey packages for [SolidPing](https://www.solidping.io), the self-hostable uptime monitoring server.

```powershell
choco install solidping
solidping serve
```

Then open http://localhost:4000. Documentation: https://docs.solidping.io

## Packages

| Package | Source | Community repository |
|---|---|---|
| `solidping` | [packages/solidping](packages/solidping) | [community.chocolatey.org/packages/solidping](https://community.chocolatey.org/packages/solidping) |

## How it is maintained

The [solidping workflow](.github/workflows/solidping.yml) runs on `windows-latest`:

- daily (and on demand), it checks the latest [solidping release](https://github.com/fclairamb/solidping/releases/latest) and, when it changed, updates the version, download URL and SHA-256 checksum, then commits the bump;
- on every run it packs the package, installs it from the local `.nupkg`, checks `solidping --version`, and uninstalls it;
- on `main`, it pushes the package to the Chocolatey community repository when that version is not there yet.

The package downloads `solidping-windows-amd64.zip` from the GitHub release and verifies it against the checksum published in `solidping-checksums.txt`; no binary is embedded.

Issues with the package: open an issue here. Issues with SolidPing itself: https://github.com/fclairamb/solidping/issues
