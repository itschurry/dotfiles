$ErrorActionPreference = 'Stop'
if (-not $env:WT_PROFILE_ID) {
    throw '로컬 Windows Terminal의 PowerShell 프로필에서 실행하십시오.'
}

$profileId = ([guid]$env:WT_PROFILE_ID).ToString('B')
$directory = Join-Path $env:LOCALAPPDATA 'Microsoft\Windows Terminal\Fragments\dotfiles'
$path = Join-Path $directory "spacing-$profileId.json"
$fragment = @{
    profiles = @(
        @{
            updates = $profileId
            font = @{ cellHeight = '1.65' }
        }
    )
}

New-Item -ItemType Directory -Path $directory -Force | Out-Null
$fragment | ConvertTo-Json -Depth 4 | Out-File -LiteralPath $path -Encoding utf8
Write-Output $path
