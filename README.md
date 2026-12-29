# Powershell Config

Powershell config with a few homebrew modules.

## What's Included

### Modules

* `Formatters` - Contains PowerShell filters for transforming command output.
  * `Format-ScoopInfo` - A pipeline filter that formats `scoop info` output as a Markdown list item containing the package name, website, and description.

* `ScoopCompletions` - A module that finds completion scripts for programs installed by [Scoop]. See my post about it [here][Post about ScoopCompletions].

* `MyUtils` - A module that contains a few utility functions (for now).
  * `Get-Chtsh` - Fetches cheat sheets from [cheat.sh](https://cheat.sh). Alias: `cht`.
  * `Get-GitRepository` - Finds git repositories under a directory by looking for a `.git` folder.
  * `Get-InstalledThemes` - Gets a list of themes installed by [Oh-My-Posh].
  * `Select-OmpTheme` - Use `fzf` to switch between [Oh-My-Posh] themes.

* `PSOpenRouter` - A module for sending chat requests to the OpenRouter API.
  * `Invoke-OpenRouterChat` - Sends a prompt to OpenRouter. Defaults to the `openrouter/free` model and reads the API key from `OPENROUTER_API_KEY`.


## What's Not Included

Some modules and commands which are referenced in this profile are not included in this GitHub repository.

- SearchTools - Contains `Invoke-Search` which allows me to open a search in the browser from the command line.

## Future Plans

- [ ] Include the functionality mentioned in _What's Not Included_.
- [ ] Add more convenience functions.
- [ ] Move ScoopCompletions into its own repository.

I use [Oh-My-Posh] as my prompt of choice. Install it using `winget install JanDeDobbeleer.OhMyPosh` or `scoop install oh-my-posh`

[PowerShell]: https://github.com/PowerShell/PowerShell
[Oh-My-Posh]: https://ohmyposh.dev
[Scoop]: https://scoop.sh
[Post about ScoopCompletions]: https://dev.to/awsomesawce/powershell-completions-installed-by-scoop-1pnd
