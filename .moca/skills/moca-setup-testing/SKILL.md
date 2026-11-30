---
name: moca-setup-testing
description: MUST use when testing a _scripts/core/*-setup.sh deploy end to end via bash -c with _helpers.sh sourced.
auto: true
---

# Testing dotfiles setup scripts from the repo root

- **When invoking**: `printf 'y\n' | XDG_CONFIG_HOME=/tmp/mt/cfg HOME=/tmp/mt PATH=/tmp/mt/bin:$PATH bash -c 'source _scripts/core/_helpers.sh; RDIR=$PWD; CDIR=$PWD/_scripts/core; source "$CDIR/moca-setup.sh"'` (×1, 2026-11-30)
- **When seeding the sandbox**: `mkdir -p /tmp/mt/bin /tmp/mt/cfg/moca`; `/tmp/mt/bin/curl` = `#!/bin/sh` + `exit 1`, chmod +x; live `AGENTS.md`/`config.jsonc` in `/tmp/mt/cfg/moca/` (×1, 2026-11-30)
- **When running a setup script directly**: the init guard computes `RDIR` as the repo's `_scripts/`, so `_helpers.sh` is not found and `read_yes_no`/`cecho`/`copy_files_if_missing` are "command not found" (×1, 2026-11-30)
- **When passing `RDIR` in the environment instead**: the guard skips sourcing helpers and `cecho` is still undefined — source `_helpers.sh` in the same shell, as above (×1, 2026-11-30)
- **When verifying real replacement/backup**: `--dry-run`/`DRY_RUN=1` skips the curl install but also every write, so it cannot show an override; stub `curl` instead and let the deploy steps run (×1, 2026-11-30)
- **When exercising the interactive override prompt**: pipe `printf 'y\n'` (or `n`) in; `read_yes_no` reads a line when stdin is not a TTY (×1, 2026-11-30)
- **When scripting fixtures**: use literal `/tmp/...` paths — moca's shell allowlist refuses variable redirect targets and `rm -rf`; clean up with `rm -r /tmp/<literal>` (×1, 2026-11-30)
