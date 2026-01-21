$ErrorActionPreference = "SilentlyContinue"

function Get-AuthHeader {
    $pair = "admin:admin"
    $encodedCreds = [System.Convert]::ToBase64String([System.Text.Encoding]::ASCII.GetBytes($pair))
    return @{ Authorization = "Basic $encodedCreds" }
}

function Run-ContinuousTest {
    param(
        [string]$Service   # "auth", "account", "transfer"
    )

    $baseUrl = "http://localhost:8080/api"
    $headers = Get-AuthHeader
    
    Write-Host ">>> Starting continuous test for service '$Service' (approx. 10 requests/sec)"
    Write-Host ">>> Press CTRL+C to stop."
    
    $count = 0
    $startParam = 0

    while ($true) {
        $start = Get-Date

        try {
            if ($Service -eq "auth") {
                # GET /auth/me
                Invoke-RestMethod -Uri "$baseUrl/auth/me" -Headers $headers -TimeoutSec 2 | Out-Null
            }
            elseif ($Service -eq "account" -or $Service -eq "acc") {
                # GET /accounts
                Invoke-RestMethod -Uri "$baseUrl/accounts" -Headers $headers -TimeoutSec 2 | Out-Null
            }
            elseif ($Service -eq "transfer") {
                # POST /transfers
                # Erzeugt eine Micro-Transaktion
                $body = @{
                    fromIban = "DE00123456780000000001"
                    toIban = "DE00123456780000000002"
                    amount = 0.01
                    reference = "Cont.Test $count"
                } | ConvertTo-Json

                Invoke-RestMethod -Uri "$baseUrl/transfers" -Method Post -Headers $headers -Body $body -ContentType "application/json" -TimeoutSec 2 | Out-Null
            }
            else {
                Write-Error "Unknown service: $Service. Use 'auth', 'account', or 'transfer'."
                break
            }

            $count++
            Write-Host -NoNewline "o" -ForegroundColor Green
            if ($count % 500 -eq 0) {
                Write-Host ""
                Write-Host "Sent $count requests..."
            }
            
        } catch {
            Write-Host "x" -NoNewline -ForegroundColor Red
        }

        #  Sleep um ca 10 requests pro Sekunde zu erreichen
        $duration = (Get-Date) - $start
        $sleepTime = 100 - $duration.TotalMilliseconds
        if ($sleepTime -gt 0) {
            Start-Sleep -Milliseconds $sleepTime
        }
    }
}

# Parameter wird übergeben
$target = $args[0]

if ([string]::IsNullOrWhiteSpace($target)) {
    Write-Host "Usage: ./continuous-test.ps1 <service_name>"
    Write-Host "Available services: auth, account, transfer"
    exit
}

Run-ContinuousTest -Service $target
