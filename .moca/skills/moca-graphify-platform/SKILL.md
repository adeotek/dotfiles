---
name: moca-graphify-platform
description: MUST use when checking whether Graphify supports an agent platform before wiring setup scripts.
auto: true
---

# Checking Graphify platform support

- **When checking Graphify support**: `grep -RIn -i 'moca' ~/.local/share/uv/tools/graphifyy/lib/python*/site-packages/graphify* 2>/dev/null | head -30` — empty = no `--platform moca`; use `moca update skills` (×1, 2026-12-18)
