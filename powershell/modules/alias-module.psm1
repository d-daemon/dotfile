<#
.SYNOPSIS
Changes to the parent directory.
.NOTES
Author: Armani Tran Ung
#>
function .. { Set-Location .. }

<#
.SYNOPSIS
Changes to the directory two levels above.
.NOTES
Author: Armani Tran Ung
#>
function ... { Set-Location ..\.. }

<#
.SYNOPSIS
Changes to the directory three levels above.
.NOTES
Author: Armani Tran Ung
#>
function .... { Set-Location ..\..\.. }

<#
.SYNOPSIS
Copy the current directory path to the clipboard.
.NOTES
Author: Armani Tran Ung
#>
function copypath { (Get-Location).Path | Set-Clipboard }

<#
.SYNOPSIS
Compute an MD5 file hash.
.NOTES
Author: Armani Tran Ung
#>
function md5 { Get-FileHash -Algorithm MD5 $args }

<#
.SYNOPSIS
Compute an SHA1 file hash.
.NOTES
Author: Armani Tran Ung
#>
function sha1 { Get-FileHash -Algorithm SHA1 $args }

<#
.SYNOPSIS
Compute an SHA256 file hash.
.NOTES
Author: Armani Tran Ung
#>
function sha256 { Get-FileHash -Algorithm SHA256 $args }

function n { notepad $args}

Remove-Alias -Name man -Force -ErrorAction SilentlyContinue

function man { Get-Help @args }

function Invoke-Eza { eza.exe --icons=auto --group-directories-first --hyperlink @args }
function l { Invoke-Eza -l --header @args }
function la { Invoke-Eza -la --header @args }
function lg { Invoke-Eza -l --git --header @args }
function lga { Invoke-Eza -la --git--header @args }
function lt { Invoke-Eza -T --level=2 @args }
function lta { Invoke-Eza -aT --level=2 -a @args }
function lgt { Invoke-Eza -l --git --T --level=2 --header @args }
function lgt { Invoke-Eza -l --git --T --level=2 --header @args }
function lgta { Invoke-Eza -la --git --T --level=2 --header @args }
function lgtf { Invoke-Eza -l --git --T --level=2 --header @args }

Set-Alias -Name ls -Value Invoke-Eza
Set-Alias -Name ll -Value l
Set-Alias -Name lla -Value la

function touch { New-Item -ItemType File $args }

function mkcd {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]$Path
    )

    $directory = New-Item -ItemType Directory -Path $Path -ErrorAction Stop
    $directory
    Set-Location -LiteralPath $directory.FUllName -ErrorAction Stop
}

Export-ModuleMember -Function '..', '...', '....', 'copypath', 'md5', 'sha1', 'sha256', 'n', 'man', 'Invoke-Eza', 'l', 'la', 'lg', 'lga', 'lt', 'lta', 'lgt', 'lgta', 'lgtf', 'touch', 'mkcd' -Alias 'ls', 'll', 'lla'
