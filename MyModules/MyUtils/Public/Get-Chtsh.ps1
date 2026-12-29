function Get-Chtsh {
    <#
    .SYNOPSIS
    Gets a cheat sheet from cheat.sh.

    .DESCRIPTION
    Queries https://cheat.sh and returns the matching cheat sheet.
    Query words are joined with '+' as cheat.sh expects. Slashes are
    preserved so language/command paths such as powershell/Get-ChildItem
    keep working. Other characters are URL-escaped.

    Use -NoColor to append ?T, which asks cheat.sh to omit ANSI colors.
    That is useful when piping to a file or Select-String.

    The cht alias is exported with this function.

    .PARAMETER Query
    One or more words that make up the cheat.sh query. Remaining
    unbound arguments are collected into this parameter, so you can
    write Get-Chtsh python reverse list without quoting.

    .PARAMETER NoColor
    Requests a plain-text cheat sheet without ANSI color codes.

    .EXAMPLE
    Get-Chtsh python reverse list

    Fetches the cheat.sh sheet for reversing a list in Python.

    .EXAMPLE
    Get-Chtsh powershell/Get-ChildItem

    Fetches the PowerShell cheat sheet for Get-ChildItem. Slashes in
    the query are preserved.

    .EXAMPLE
    Get-Chtsh -NoColor python reverse list | Select-String 'reversed'

    Fetches a colorless sheet and searches it.

    .EXAMPLE
    cht tar extract

    Uses the cht alias to query cheat.sh.

    .LINK
    https://cheat.sh
    #>
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [Parameter(Position = 0, ValueFromRemainingArguments)]
        [string[]]$Query,

        [switch]$NoColor
    )

    $joined = @(
        foreach ($part in $Query) {
            if ([string]::IsNullOrWhiteSpace($part)) { continue }
            ($part.Trim() -replace '\s+', '+')
        }
    ) -join '+'

    $encodedChars = foreach ($ch in $joined.ToCharArray()) {
        $s = [string]$ch
        if ($s -match '^[A-Za-z0-9\-._~+:/]$') {
            $s
        }
        else {
            [uri]::EscapeDataString($s)
        }
    }
    $encodedQuery = -join $encodedChars

    $uri = if ($encodedQuery) {
        "https://cheat.sh/$encodedQuery"
    }
    else {
        'https://cheat.sh/'
    }

    if ($NoColor) {
        $uri = "${uri}?T"
    }

    try {
        $response = Invoke-RestMethod -Uri $uri

        # Invoke-RestMethod tries JSON parsing on unknown content types.
        # A cheat sheet that is only a /* ... */ comment is treated as
        # JSON-with-comments and comes back as $null.
        if ($null -eq $response) {
            $response = (Invoke-WebRequest -Uri $uri -UseBasicParsing).Content
        }

        $response
    }
    catch {
        Write-Error "Get-Chtsh failed to retrieve '$uri': $($_.Exception.Message)"
    }
}

Set-Alias -Name cht -Value Get-Chtsh
