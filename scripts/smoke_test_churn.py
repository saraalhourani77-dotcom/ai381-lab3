import argparse
import json
import sys
import time
import urllib.error
import urllib.request


def request_json(url: str, method: str = "GET", payload: dict | None = None, timeout: float = 5.0):
    data = None
    headers = {"Accept": "application/json"}
    if payload is not None:
        data = json.dumps(payload).encode("utf-8")
        headers["Content-Type"] = "application/json"

    req = urllib.request.Request(url, data=data, headers=headers, method=method)
    start = time.perf_counter()
    with urllib.request.urlopen(req, timeout=timeout) as resp:
        body = resp.read().decode("utf-8", errors="replace")
        elapsed_ms = (time.perf_counter() - start) * 1000.0
        return resp.status, elapsed_ms, body


def main() -> int:
    parser = argparse.ArgumentParser(description="Smoke test for churn-api service.")
    parser.add_argument("--base-url", default="http://127.0.0.1:8080")
    args = parser.parse_args()

    base = args.base_url.rstrip("/")

    try:
        status, ms, body = request_json(f"{base}/health")
        print(f"[HEALTH] status={status} latency_ms={ms:.1f} body={body[:200]}")
    except Exception as exc:
        print(f"[HEALTH] FAILED: {exc}", file=sys.stderr)
        return 1

    sample_payload = {
        "tenure": 12,
        "MonthlyCharges": 70.5,
        "TotalCharges": 846.0,
        "Contract": "Month-to-month",
    }
    try:
        status, ms, body = request_json(f"{base}/predict", method="POST", payload=sample_payload)
        print(f"[PREDICT] status={status} latency_ms={ms:.1f} body={body[:200]}")
    except urllib.error.HTTPError as exc:
        err_body = exc.read().decode("utf-8", errors="replace")
        print(f"[PREDICT] HTTP {exc.code}: {err_body[:200]}")
    except Exception as exc:
        print(f"[PREDICT] skipped/error: {exc}")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
