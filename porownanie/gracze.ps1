
param(
    [int]$AppId
)

$ErrorActionPreference = "Stop"

$url = "https://api.steampowered.com/ISteamUserStats/GetNumberOfCurrentPlayers/v1/?appid=$AppId"

$response = Invoke-RestMethod -Uri $url -UseBasicParsing -TimeoutSec 20

Write-Output "ID gry: $AppId"
Write-Output "Liczba graczy online: $($response.response.player_count)"
