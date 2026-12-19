# AI381 Lab 5 — GitOps, Kubernetes, Argo CD & Observability

- Branch: `lab5` (https://github.com/saraalhourani77-dotcom/ai381-lab3/tree/lab5)
- Runtime: Minikube (Docker driver, 3072 MB RAM, `metrics-server` enabled)
- Workload: `churn-api` via Kustomize (`deploy/base`) with `churn-api:local` (2/2 replicas + HPA)
- GitOps: Argo CD `Application` in `deploy/argocd/application.yaml` (`prune: true`, `selfHeal: true`)
- Verification: `scripts/smoke_test_churn.py`, `scripts/verify_lab5.sh`, `scripts/gitops_drift_check.sh`
- Reports: `drift/drift-report.md`, `reports/lab5-summary.md`
- Observability: `monitoring/` manifests retained; live stack removed during testing to protect 3072 MB RAM

## Quick Verification
~~~bash
./scripts/verify_lab5.sh
./scripts/gitops_drift_check.sh || true
~~~
