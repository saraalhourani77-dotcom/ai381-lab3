#!/usr/bin/env bash
set -euo pipefail

APP_NAME="${1:-churn-api}"
ARGOCD_NS="${2:-argocd}"
TARGET_NS="${3:-churn}"

echo "=== Argo CD Application ==="
kubectl -n "$ARGOCD_NS" get applications.argoproj.io "$APP_NAME" -o yaml 2>/dev/null || true

echo "=== Live Manifest Diff (dry-run server-side) ==="
kubectl apply -k deploy/base -n "$TARGET_NS" --dry-run=server -o name
