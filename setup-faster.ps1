$ErrorActionPreference = "Stop"

Write-Host ">>> Stopping Cluster (Saving State)..."
k3d cluster stop banking-cluster

Write-Host ">>> Starting Cluster..."
k3d cluster start banking-cluster

Write-Host ">>> Fixing kubeconfig for eduroam/restricted networks..."
$port = (docker ps --filter "name=k3d-banking-cluster-serverlb" --format "{{.Ports}}" | Select-String -Pattern '0\.0\.0\.0:(\d+)->6443' | ForEach-Object { $_.Matches.Groups[1].Value })
kubectl config set-cluster k3d-banking-cluster --server=https://127.0.0.1:$port

Write-Host ">>> Waiting for Database..."
kubectl wait --namespace banking --for=condition=ready pod --selector=app=postgres --timeout=120s

Write-Host ">>> Done. System resumed."
