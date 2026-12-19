#!/usr/bin/env bash
set -euo pipefail

APP_NAME="${1:-churn-api}"
ARGOCD_NS="${2:-argocd}"
TARGET_NS="${3:-churn}"

echo "=== Argo CD Application Summary ==="
kubectl -n "$ARGOCD_NS" get applications.argoproj.io "$APP_NAME" 2>/dev/null || echo "Application CRD not present yet"

echo "=== Server-Side Dry-Run Check (deploy/base) ==="
kubectl apply -k deploy/base -n "$TARGET_NS" --dry-run=server -o name
