# chocolatey-packages

Chocolatey packages for [SolidPing](https://www.solidping.io), the self-hostable uptime monitoring server.

```powershell
choco install solidping
solidping serve
```

Then open http://localhost:4000. Documentation: https://docs.solidping.io

To install only the `sp` CLI, which manages and monitors SolidPing instances:

```powershell
choco install solidping-client
sp.exe --help
```

In PowerShell, `sp` is a built-in alias of `Set-ItemProperty`: call the CLI as `sp.exe` there. Command Prompt and other shells can use `sp`.

## Packages

| Package | Source | Community repository |
|---|---|---|
| `solidping` | [packages/solidping](packages/solidping) | [community.chocolatey.org/packages/solidping](https://community.chocolatey.org/packages/solidping) |
| `solidping-client` | [packages/solidping-client](packages/solidping-client) | [community.chocolatey.org/packages/solidping-client](https://community.chocolatey.org/packages/solidping-client) |

## How it is maintained

The [solidping workflow](.github/workflows/solidping.yml) runs on `windows-latest`:

- daily (and on demand), [scripts/bump-solidping.ps1](scripts/bump-solidping.ps1) checks the latest [solidping release](https://github.com/fclairamb/solidping/releases/latest) and, when it changed, updates the version, download URL and SHA-256 checksum of both packages, then commits the bump;
- on every run, for each package, it packs it, installs it from the local `.nupkg`, checks `solidping --version` / `sp.exe --version`, and uninstalls it;
- on `main`, it pushes each package to the Chocolatey community repository when that version is not there yet.

When moderation sends a version back (Waiting for Maintainer), fix the package files on `main`, then run the workflow by hand with `resubmit_package` and `resubmit_version`: it rebuilds that version with the current files and uploads it again, as Chocolatey asks. Newer versions are held until the first one is approved.

The packages download `solidping-windows-amd64.zip` / `sp-windows-amd64.zip` from the GitHub release and verify them against the checksum published in `solidping-checksums.txt` / `sp-checksums.txt`; no binary is embedded.

Issues with the package: open an issue here. Issues with SolidPing itself: https://github.com/fclairamb/solidping/issues
