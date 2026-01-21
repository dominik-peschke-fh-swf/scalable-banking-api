$Start = Get-Date

Write-Host "Starting TRANSFER Stress Test on http://localhost:8080/api/transfers..."

$ScriptBlock = {
    param($headers)
    
    # Body for transfer request
    $body = @{
        fromIban = "DE00123456780000000001"
        toIban = "DE00123456780000000002"
        amount = 1.00
        reference = "Stress Test Transfer"
    } | ConvertTo-Json

    # Each job runs 10 requests
    1..10 | ForEach-Object {
        try {
            Invoke-RestMethod -Uri "http://localhost:8080/api/transfers" -Method Post -Headers $headers -Body $body -ContentType "application/json" -ErrorAction SilentlyContinue | Out-Null
            Start-Sleep -Milliseconds 100
        } catch {
            # Ignore errors (e.g. concurrent modification or insufficient funds if limits reached)
        }
    }
}

$pair = "admin:admin"
$encodedCreds = [System.Convert]::ToBase64String([System.Text.Encoding]::ASCII.GetBytes($pair))
$headers = @{ Authorization = "Basic $encodedCreds" }

# Start 5 jobs = 5 concurrent users, 5*10 = 50 requests total
Write-Host "Spawning 5 background jobs..."
$jobs = 1..5 | ForEach-Object {
    Start-Job -ScriptBlock $ScriptBlock -ArgumentList $headers
}

Write-Host "Jobs started. Waiting for completion..."
$jobs | Wait-Job | Out-Null
$jobs | Remove-Job

$End = Get-Date
Write-Host "Finished in $(($End - $Start).TotalSeconds) seconds."
