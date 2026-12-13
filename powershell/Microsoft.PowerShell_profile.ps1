if (-not (Test-Path $PROFILE)) {
    New-Item -ItemType File -Path $PROFILE -Force | Out-Null
}

. '$HOME\AppData\Local\PowerShell\completions\mise.ps1'

Import-Module "$HOME\Desktop\GitHub\dotfile\powershell\modules\alias-module.psm1"
Import-Module "$HOME\Desktop\GitHub\dotfile\powershell\modules\bat-module.psm1"

Import-Module PSReadLine

Invoke-Expression (& { (starship init powershell | Out-String) })
Invoke-Expression (& { (zoxide init powershell | Out-String) })

$activation = '(&mise activate pwsh) | Out-String | Invoke-Expression'
if (-not (Select-String -Path $PROFILE -SimpleMatch $activation -Quiet)) {
    Add-Content $PROFILE $activation
}

# Set-PSReadLineOption -PredictionSource History
Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete
Set-PSReadLineOption -PredictionSource HistoryAndPlugin
Set-PSReadLineOption -PredictionViewStyle ListView
