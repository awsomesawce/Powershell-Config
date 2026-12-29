# MyUtils

A miscellany of utility functions.

## Why

These are functions which I house here until I find a better place for them. They are automatically loaded using PowerShell's `$env:PSModulePath`.

## What's in it

- `Get-Chtsh` - Fetches a cheat sheet from [cheat.sh](https://cheat.sh). Query words are joined with `+`, and slashes are preserved so paths such as `powershell/Get-ChildItem` work. The `cht` alias is exported with this function.
- `Get-GitRepository` - Finds git repositories under a directory by looking for a `.git` folder. Returns `DirectoryInfo` objects for each repository root.
- `Get-InstalledThemes` - Lists Oh My Posh themes from `$env:POSH_THEMES_PATH`.
- `Select-OmpTheme` - Uses `fzf` to select an Oh My Posh theme from the installed themes, then applies that theme.

## Usage

```powershell
# Fetch a cheat sheet from cheat.sh
Get-Chtsh python reverse list
cht powershell/Get-ChildItem

# Omit ANSI colors when piping to a file or Select-String
Get-Chtsh -NoColor python reverse list | Select-String 'reversed'

# Find git repositories that are direct children of a directory
Get-GitRepository ~/src

# Search nested directories, up to three levels deep
Get-GitRepository ~/src -Recurse -Depth 3 |
    Select-Object -ExpandProperty FullName

# List installed Oh My Posh themes
Get-InstalledThemes

# Pick a theme with fzf and apply it to the current session
Select-OmpTheme
```

`Get-InstalledThemes` and `Select-OmpTheme` require Oh My Posh and a populated `$env:POSH_THEMES_PATH`. `Select-OmpTheme` also requires `fzf`.
