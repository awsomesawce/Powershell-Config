# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Added

- `Get-Chtsh` in the `MyUtils` module, with a `cht` alias. It queries cheat.sh, joins query words with `+`, preserves slashes, and supports `-NoColor` to strip ANSI colors.
- Root `.gitattributes` with `* text=auto` so line endings stay consistent across platforms.
- This changelog.

### Changed

- `Invoke-OpenRouterChat` comment-based help now documents the actual default model, `openrouter/free`.
- `MyModules/PSOpenRouter/README.md` now describes the current parameters, default model, API key lookup, pipeline input, and `-PassThru` behavior.
- `MyModules/MyUtils/README.md` now documents `Get-GitRepository`, `Get-InstalledThemes`, and `Select-OmpTheme`, with usage examples.
- Root `README.md` lists the current modules and functions, including `PSOpenRouter` and `Get-GitRepository`, and no longer mentions the removed `which` helper.
- `Formatters` and `MyUtils` manifests now declare `CompatiblePSEditions` (`Desktop`, `Core`) and `PowerShellVersion` (`5.1`).
- All four `MyModules` manifests now set `LicenseUri` to the repository MIT license.

### Fixed

- Removed stale `.NOTES` commentary from `Get-ScoopCompletions` about a symlink `Where-Object` filter that is no longer in the function.
- The PowerShell profile uses `Set-Alias` instead of `New-Alias` so re-sourcing `$PROFILE` does not fail on aliases that already exist.
- The PowerShell profile prepends `MyModules` to `$env:PSModulePath` only when that path is not already present, so re-sourcing `$PROFILE` does not add duplicate entries.
- The PowerShell profile imports SearchTools only when `~/Documents/BASICS/SearchTools/SearchTools.psd1` exists, so startup does not error on machines without that module.
- The PowerShell profile loads `gh` completions only when `gh` is installed, so startup does not error when GitHub CLI is missing.
