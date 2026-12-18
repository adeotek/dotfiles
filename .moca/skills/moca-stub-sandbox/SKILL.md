---
name: moca-stub-sandbox
description: MUST use when verifying ai-tools-update.sh, rtk-setup.sh, or Run-AIToolsUpdate.ps1 pass env vars or flags to the right command without touching host config.
auto: true
---

# Stub sandbox for command wiring

- **When building the sandbox**: `T=$(mktemp -d); mkdir -p "$T/bin" "$T/home"; LOG="$T/log"` and clean up with `rm -rf "$T"` (×1, 2026-12-18)
- **When running the stub**: put `chmod +x` stubs in `$T/bin`, run `env -i HOME="$T/home" PATH="$T/bin:/usr/bin:/bin"`; stub `rtk` logs `"$* | RTK_ONRAMP_DISABLED=${RTK_ONRAMP_DISABLED-unset}"` to `$LOG` (×1, 2026-12-18)
- **When a plain attempt skips the stub PATH/HOME**: real tools/agents are detected and live configs can change; a missing `rtk` stub makes `has rtk`/`Has rtk` skip the branch; `--dry-run` cannot prove env reaches child (×1, 2026-12-18)
- **When testing PowerShell or bash setup**: use `/usr/bin/pwsh -NoProfile -File <script>` under `env -i HOME="$T/home" PATH="$T/bin"`; bash `_helpers.sh` scripts need `/usr/bin:/bin` after `$T/bin` (×1, 2026-12-18)
- **When proving env scoping**: stub two consecutive calls and assert the first sees `=1` while the next sees `unset` or the preset value (×1, 2026-12-18)
