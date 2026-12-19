# Lab 5 Drift & GitOps Report

## Target Architecture
- Repository & Branch: `https://github.com/saraalhourani77-dotcom/ai381-lab3` (`lab5`)
- GitOps Controller: Argo CD `Application` in `deploy/argocd/application.yaml` pointing to `deploy/base` (`churn` namespace, `prune: true`, `selfHeal: true`).
- Runtime: Minikube (Docker driver, 3072 MB RAM, `metrics-server` enabled).

## Drifts Encountered & Mitigations
1. **GHCR Image Pull / Timeout**: Initial `deploy/base` image references hit timeouts/missing tags; `churn-api` was stabilized at `2/2` replicas using `churn-api:local`.
2. **HPA Metrics Warm-up**: `HorizontalPodAutoscaler/churn-api` initially reported unavailable CPU metrics until pods reached `Ready`.
3. **Memory Pressure During Lab Execution**: `monitoring` was temporarily uninstalled during live cluster checks to protect `churn-api` and `argocd` stability; its manifests remain tracked in the repo.

## Verification Scripts
- `scripts/smoke_test_churn.py`: Health & prediction endpoint smoke test with latency measurement.
- `scripts/verify_lab5.sh`: End-to-end cluster, Git, and port-forwarded API check.
- `scripts/gitops_drift_check.sh`: Argo CD application status and server-side dry-run validation.
