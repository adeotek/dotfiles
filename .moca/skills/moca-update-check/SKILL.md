---
name: moca-update-check
description: MUST use when verifying dotfiles script changes with ./ai-tools-update.sh --dry-run
auto: true
---

# AI tools update dry-run check

- **When checking script or config changes**: run `./ai-tools-update.sh --dry-run | head -80` from the repo root to exercise the update flow without side effects (×1, 2026-12-22)
- **When Claude Code lines are missing from the output**: a plain run fails `has claude` when `claude` is not on PATH; put `claude`/`graphify`/`rtk` stubs first on PATH to see the `DRY-RUN:` lines (×1, 2026-12-22)
