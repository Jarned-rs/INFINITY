# V1.0.0

#starting the game
function Initialize-Game {
    $cash = 100
    $prodRate = 1
    $prodAmount = 0
    $upgradeCost = 110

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

function Update-UpgradeCost {
    param (
        $data
    )
    $data[3].Value *= 1.1
    return $data
}

#displaying the main menu
function Show-MainMenu {
    param (
        $data
    )
    Write-Host "`e[0J" -NoNewline
    Write-Host "=================================="
    Write-Host "INFINITY"
    Write-Host "=================================="
    Write-Host ""
    Write-Host "Your stats/costs:"

    foreach ($d in $data) {
        Write-Host "$($d.Name): $($d.Value)"
    }
    

    $rows = @(
        [PSCustomObject]@{Name = "Select an action:"; Value = ""}
        [PSCustomObject]@{Name = "1."; Value = "Generate one coin"}
        [PSCustomobject]@{Name = "2."; Value = "Buy an upgrade"}
        [PSCustomObject]@{Name = "3."; Value = "Quit"}
    )
    foreach ($r in $rows){
        Write-Host $r.Name $r.Value
    }
}

function Invoke-MenuOption {
    param (
        $choice,
        $data
    )

    switch ($choice) {
        "1" {
            $data[0].Value += 1
        }

        "2" {
            if ($data[0].Value -ge $data[3].Value) {
                $data[0].Value -= $data[3].Value
                $data[2].Value += 1
                Update-UpgradeCost -data $data
            }
            else {
                Write-Host "Not enough money!"
            }
        }

        "3" {
            return $false
        }

        default {
            Write-Host "Invalid option!"
        }
    }

    return $true
}

#main game loop
$data = Initialize-Game
$running = $true
$lastUpdate = [datetime]::UtcNow

[Console]::SetCursorPosition(0, 0)
Show-MainMenu -data $data

while ($running) {

    #update currency every second
    if (([datetime]::UtcNow - $lastUpdate).TotalSeconds -ge 1) {
        Update-Currency -data $data
        $lastUpdate = $lastUpdate.AddSeconds(1)
        [Console]::SetCursorPosition(0, 0)
        Show-MainMenu -data $data
    }

    if ([Console]::KeyAvailable) {
        $choice = [System.Console]::ReadKey($true).KeyChar.ToString()
        $running = Invoke-MenuOption -data $data -choice $choice
        [Console]::SetCursorPosition(0, 0)
        Show-MainMenu -data $data
    }
    Start-Sleep -Milliseconds 50
}
