$ErrorActionPreference = "Stop"

Write-Host ">>> Stopping Cluster (Saving State)..."
k3d cluster stop banking-cluster

Write-Host ">>> Starting Cluster..."
k3d cluster start banking-cluster

Write-Host ">>> Waiting for Database..."
kubectl wait --namespace banking --for=condition=ready pod --selector=app=postgres --timeout=120s

Write-Host ">>> Done. System resumed."
