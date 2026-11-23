function Get-GitRepository {
    <#
    .SYNOPSIS
    List git repositories in a directory.
    .EXAMPLE
    Get-GitRepository ~/src
    .EXAMPLE
    Get-GitRepository ~/src -Recurse -Depth 3 | Select-Object -ExpandProperty FullName
    #>
    [CmdletBinding()]
    [OutputType([System.IO.DirectoryInfo])]
    param(
        [Parameter(Position = 0, ValueFromPipeline, ValueFromPipelineByPropertyName)]
        [Alias('FullName')]
        [string[]]$Path = '.',

        [switch]$Recurse,

        # Max levels below -Path to search (1 = direct children). Only used with -Recurse.
        [ValidateRange(1, [int]::MaxValue)]
        [int]$Depth = [int]::MaxValue
    )
    begin {
        function Find-Repo([System.IO.DirectoryInfo]$Dir, [int]$Level) {
            foreach ($d in Get-ChildItem -LiteralPath $Dir.FullName -Directory -Force -ErrorAction SilentlyContinue) {
                if ($d.Name -eq '.git') { continue }
                if (Test-Path -LiteralPath (Join-Path $d.FullName '.git')) {
                    $d   # repo found; don't descend into it
                }
                elseif ($Recurse -and $Level -lt $Depth -and -not $d.Attributes.HasFlag([IO.FileAttributes]::ReparsePoint)) {
                    Find-Repo $d ($Level + 1)   # skip symlinks/junctions to avoid loops
                }
            }
        }
    }
    process {
        foreach ($p in $Path) {
            Find-Repo (Get-Item -LiteralPath $p -Force) 1
        }
    }
}