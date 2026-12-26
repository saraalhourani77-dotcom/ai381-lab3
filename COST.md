# Lab 6 Cost & Resource Notes

- **Model & Runtime:** `qwen2.5:3b` running locally via Ollama in Docker (`llm-ollama-1`), with no paid external LLM API calls.
- **Observed Footprint:** ~2.44 GiB RAM usage during active inference and high CPU utilization across available cores during warm-up/benchmarking.
- **Benchmark Status:** Pending final latency/throughput numbers from `python -m llm.benchmark` (update once the run completes).