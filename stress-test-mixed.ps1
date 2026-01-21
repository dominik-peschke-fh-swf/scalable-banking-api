$ErrorActionPreference = "SilentlyContinue"

# Auth Header
$adminAuth = "Basic " + [Convert]::ToBase64String([Text.Encoding]::ASCII.GetBytes("admin:admin"))
$headers = @{ Authorization = $adminAuth }
$baseUrl = "http://localhost:8080/api"

Write-Host ">>> Starting MIXED Load Test (Running in Background Jobs)..."
Write-Host "   - Account:  3 req/s (Steady)"
Write-Host "   - Transfer: 5 <-> 3 req/s (Alternating)"
Write-Host "   - Auth:     1 <-> 0 req/s (Alternating)"
    Write-Host ">>> Press CTRL+C to stop."


$workerScript = {
    param($serviceType, $baseUrl, $headers)
    $ErrorActionPreference = "SilentlyContinue"
    $counter = 0

    while ($true) {
        $start = Get-Date
        
        # Anzahl der Requests
        $reqCount = 0
        if ($serviceType -eq "account") {
            $reqCount = 3
        }
        elseif ($serviceType -eq "transfer") {
            # Alternate 5 and 3
            if ($counter % 2 -eq 0) { $reqCount = 5 } else { $reqCount = 3 }
        }
        elseif ($serviceType -eq "auth") {
            # Alternate 1 and 0
            if ($counter % 2 -eq 0) { $reqCount = 1 } else { $reqCount = 0 }
        }

        # Req Batches senden
        if ($reqCount -gt 0) {
            1..$reqCount | ForEach-Object {
                try {
                    if ($serviceType -eq "account") {
                        Invoke-RestMethod -Uri "$baseUrl/accounts" -Headers $headers -TimeoutSec 1 | Out-Null
                    }
                    elseif ($serviceType -eq "auth") {
                        Invoke-RestMethod -Uri "$baseUrl/auth/me" -Headers $headers -TimeoutSec 1 | Out-Null
                    }
                    elseif ($serviceType -eq "transfer") {
                        $body = @{
                            fromIban = "DE00123456780000000001"
                            toIban = "DE00123456780000000002"
                            amount = 0.01
                            reference = "MixedTest-$counter"
                        } | ConvertTo-Json
                        Invoke-RestMethod -Uri "$baseUrl/transfers" -Method Post -Headers $headers -Body $body -ContentType "application/json" -TimeoutSec 1 | Out-Null
                    }
                } catch {
                    # dadaddada
                }
            }
        }

        $counter++
        
        # Sleep um die Anfragen gleichmäßig zu verteilen
        $elapsed = (Get-Date) - $start
        $sleepMs = 1000 - $elapsed.TotalMilliseconds
        if ($sleepMs -gt 0) {
            Start-Sleep -Milliseconds $sleepMs
        }
    }
}

# Startet die Jobs
$jobs = @()
$jobs += Start-Job -ScriptBlock $workerScript -ArgumentList "account", $baseUrl, $headers
$jobs += Start-Job -ScriptBlock $workerScript -ArgumentList "transfer", $baseUrl, $headers
$jobs += Start-Job -ScriptBlock $workerScript -ArgumentList "auth", $baseUrl, $headers


try {
    while($true) {
        Start-Sleep -Seconds 1
    }
} finally {
    Write-Host "`n>>> Stopping jobs..."
    $jobs | Stop-Job
    $jobs | Remove-Job
    Write-Host ">>> Done."
}
