# Lab 5 Drift & GitOps Summary
- Environment: Minikube (Docker driver, 3072MB RAM, metrics-server)
- Workload: `churn-api` verified at 2/2 replicas using local image `churn-api:local` after GHCR pull timeouts/registry mismatches.
- GitOps: Argo CD `Application` defined at `deploy/argocd/application.yaml` targeting `lab5` (`deploy/base`).
