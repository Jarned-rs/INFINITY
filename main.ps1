# V1.0.0

#starting the game
function Initialize-Game {
    $cash = 100
    $prodRate = 1
    $prodAmount = 0
    $upgradeCost = ($cash * 1.1)

    $data = @(
        [PSCustomObject]@{Name = "Cash"; Value = $cash}
        [PSCustomObject]@{Name = "Production Rate"; Value = $prodRate}
        [PSCustomObject]@{Name = "Production Amount"; Value = $prodAmount}
        [PSCustomObject]@{Name = "Upgrade Cost"; Value = $upgradeCost}
    )
    return $data
}

#updating currency function
function Update-Currency {
    param (
        $data
    )
    $data[0].Value += $data[2].Value
    return $data
}

#displaying the main menu
function Show-MainMenu {
    param (
        $data
    )
    Write-Host "=================================="
    Write-Host "INFINITY"
    Write-Host "=================================="
    Write-Host ""
    Write-Host "Your stats/costs:"

    foreach ($d in $data) {
        Write-Host "$($d.Name): $($d.Value)"
    }

    Write-Host "Select an action: "
    Write-Host ("{0,-4} {1,12}" -f "1.", "Generate 1 coin")
    Write-Host ("{0,-4} {1,12}" -f "2.", "Buy an upgrade")
    Write-Host ("{0,-4} {1,12}" -f "3.", "Quit")
    Write-Host ""

    $choice = Read-Host "What would you like to do?"
    return $choice
}

function Invoke-MenuOption {
    param (
        $data
    )

    $running = $true

    while ($running -eq $true) {

        Update-Currency -data $data

        $choice = Show-MainMenu -data $data

        switch ($choice) {
            "1" {
                $data[0].Value += 1
            }

            "2" {
                if ($data[0].Value -ge $data[3].Value) {
                    $data[0].Value -= $data[3].Value
                    $data[2].Value += 1
                    Write-Host "Bought!" -ForegroundColor Green
                }
                else {
                    Write-Host "Not enough money!"
                }

                Read-Host "Press enter to return to the main menu"
            }

            "3" {
                $running = $false
                return
            }

            default {
                Write-Host "Invalid Option"
                Read-Host "Press enter to return to the main menu"
            }
        }

        Clear-Host
    }
}

$data = Initialize-Game
Invoke-MenuOption -data $data
