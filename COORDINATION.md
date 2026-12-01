# Multi-agent coordination

Problem: two agents edit the same file, both hit a limit, the file ends up half-patched and
neither can tell what the other did.

Fix: leases, an append-only log, and a build step. Agents never edit the assembled output.

## Lease protocol

Before touching anything, append a claim to `WORK-LOG.md` and add it to `status.json`: