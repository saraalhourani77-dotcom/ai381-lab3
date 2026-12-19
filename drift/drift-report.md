# Lab 5 Drift & GitOps Report

## Environment
- Cluster: Minikube (Docker driver, 3072 MB RAM, `metrics-server` enabled)
- Branch: `lab5` on `https://github.com/saraalhourani77-dotcom/ai381-lab3`
- Observability note: `monitoring` stack was uninstalled during execution to preserve memory for `churn-api` and `argocd`, while manifests remain in the repository.

## Observed Drift & Resolution
1. **Image pull / registry mismatch**: Initial `deploy/base` references to GHCR hit pull timeouts/missing tags, so `churn-api` was rolled out to `2/2` replicas using local image `churn-api:local`.
2. **HPA metrics timing**: `HorizontalPodAutoscaler/churn-api` reported temporary CPU metric unavailability before pods became ready.
3. **GitOps reconciliation**: Argo CD `Application` (`deploy/argocd/application.yaml`) tracks `deploy/base` on branch `lab5` with automated prune and self-heal enabled.

## Verification Commands
- `./scripts/verify_lab5.sh churn churn-api 8080`
- `./scripts/gitops_drift_check.sh churn-api argocd churn`
