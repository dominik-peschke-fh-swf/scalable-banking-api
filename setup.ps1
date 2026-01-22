$ErrorActionPreference = "Stop"

Write-Host ">>> Building Application..."
./mvnw.cmd clean package -DskipTests

Write-Host ">>> Building Docker Images..."
docker build -t banking-auth-service:latest ./auth-service
docker build -t banking-account-service:latest ./account-service
docker build -t banking-transfer-service:latest ./transfer-service

Write-Host ">>> Creating Cluster..."
k3d cluster delete banking-cluster 2>$null
k3d cluster create banking-cluster --port "8080:80@loadbalancer" --agents 2

Write-Host ">>> Fixing kubeconfig for eduroam/restricted networks..."
$port = (docker ps --filter "name=k3d-banking-cluster-serverlb" --format "{{.Ports}}" | Select-String -Pattern '0\.0\.0\.0:(\d+)->6443' | ForEach-Object { $_.Matches.Groups[1].Value })
kubectl config set-cluster k3d-banking-cluster --server=https://127.0.0.1:$port

Write-Host ">>> Importing Images..."
k3d image import banking-auth-service:latest -c banking-cluster
k3d image import banking-account-service:latest -c banking-cluster
k3d image import banking-transfer-service:latest -c banking-cluster
k3d image import postgres:16-alpine -c banking-cluster
docker pull prom/prometheus
k3d image import prom/prometheus -c banking-cluster
docker pull grafana/grafana
k3d image import grafana/grafana -c banking-cluster

Write-Host ">>> Applying Manifests..."
# RBAC zuerst anwenden, um Problem zu umgehen
kubectl apply -f k8s/monitoring/rbac.yaml
kubectl apply -f k8s/namespace.yaml
kubectl apply -f k8s/postgres.yaml
kubectl apply -f k8s/services.yaml
kubectl apply -f k8s/ingress.yaml
kubectl apply -f k8s/monitoring/

Write-Host ">>> Waiting for Database..."
kubectl wait --namespace banking --for=condition=ready pod --selector=app=postgres --timeout=180s

Write-Host ">>> Done."
Write-Host "App: http://localhost:8080"
Write-Host "Grafana: kubectl port-forward svc/grafana 3000:3000 -n banking -> http://localhost:3000"
