---
name: moca-shellcheck-core
description: Check _scripts/core shell scripts with shellcheck -x run from inside _scripts/core.
auto: true
---

# Shellcheck core scripts

- **When shellchecking `_scripts/core/*.sh`**: run `cd _scripts/core && shellcheck -x <script>.sh`; plain `shellcheck _scripts/core/<script>.sh` exits 1 with SC1091 on sourced `_helpers.sh` (×1, 2026-12-27)
