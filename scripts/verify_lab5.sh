#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="${1:-churn}"
SVC="${2:-churn-api}"
LOCAL_PORT="${3:-8080}"

echo "=== 1. Cluster & Git Context ==="
git rev-parse --abbrev-ref HEAD
git log -n 1 --oneline
kubectl get nodes -o wide

echo "=== 2. Workload Status ==="
kubectl -n "$NAMESPACE" get deploy,svc,hpa,pods -o wide

echo "=== 3. Health Check via Port-Forward ==="
SVC_PORT="$(kubectl -n "$NAMESPACE" get svc "$SVC" -o jsonpath='{.spec.ports[0].port}')"
kubectl -n "$NAMESPACE" port-forward "svc/${SVC}" "${LOCAL_PORT}:${SVC_PORT}" >/tmp/churn_pf.log 2>&1 &
PF_PID=$!
trap 'kill "$PF_PID" 2>/dev/null || true' EXIT

sleep 2
curl -fsS -i "http://127.0.0.1:${LOCAL_PORT}/health" || {
  echo "Health check failed; port-forward log:"
  cat /tmp/churn_pf.log
  exit 1
}
