# Sync protocol

Two agents, no shared memory. The repo is the only channel. Make it deterministic.

## Before running an agent

```bash
git checkout -b work/$(date +%Y%m%d-%H%M)
git add -A && git commit -m "checkpoint before agent run"