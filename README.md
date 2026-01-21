# Banking Microservices Project

## Prerequisites
- Windows, bisher nicht für Codespaces ausgelegt
- Docker Desktop
- Java 21+
- k3d
- kubectl

## Execution

### Setup (Build & Deploy)
Kompiliert den Code, baut die Images und rekonstruiert den Cluster. 
!! Alle Daten  gehen verloren !!

```powershell
powershell -ExecutionPolicy Bypass -File .\setup.ps1
```

### Fast Restart
Fährt Cluster kurz runter und dann wieder hcoh.
```powershell
.\setup-faster.ps1
```

## Access

| Service | URL | Note |
|---|---|---|
| **Application** | [http://localhost:8080](http://localhost:8080) | Entry point via Ingress |
| **Grafana** | [http://localhost:3000](http://localhost:3000) | Port-Forward erforderlich |

## Pods anzeigen
```powershell
kubectl get pods -n banking
```

## HPAs anzeigen
```powershell
kubectl get hpa -n banking
``` 
oder
```powershell
kubectl get hpa -n banking -w
``` 

## Commands

**Forward Grafana Port:**
```powershell
kubectl port-forward svc/grafana 3000:3000 -n banking
```

**View Logs:**
```powershell
kubectl logs -l app=auth-service -n banking
kubectl logs -l app=postgres -n banking
```

**Continuous Load Test:**
```powershell
.\stress-test-continuous.ps1 transfer
# oder auth / account
```
**One-Time Load Test:**
```powershell
.\stress-test-transfer.ps1 
# 5 mal 10 Transfers
```