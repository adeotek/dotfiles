# Agent Coding Guidelines for AdeoTEK Dotfiles

Modular Bash-based system for managing Linux dev environments (Arch, Debian/Ubuntu/Pop!OS, Fedora/RHEL) via GNU Stow. WSL2 supported.

## Commands

```bash
./unattended_setup.sh ls                                          # list packages
./unattended_setup.sh --packages git,nvim --dry-run --verbose    # safe test run
cd _scripts/core && source _helpers.sh && source git-install.sh --verbose --dry-run
shellcheck _scripts/core/*.sh setup.sh unattended_setup.sh update.sh
```

## Architecture

### Entry Points
- `setup.sh` — interactive menu-driven setup
- `unattended_setup.sh` — CLI flags, good for automation/testing
- `update.sh` — system + tool updates
- `_scripts/core/_options.sh` — defines all task arrays and `TASK_TYPES`/`TASK_ARGS` mappings

### Shared State (set by `_helpers.sh`)
| Variable | Purpose |
|----------|---------|
| `RDIR` | Repo root directory |
| `CDIR` | `_scripts/core/` path |
| `CURRENT_OS_ID` | Detected OS (`arch`, `debian`, `ubuntu`, `pop`, `fedora`, `redhat`) |
| `DRY_RUN` | 1 when `--dry-run` passed |
| `VV` | 1 when `--verbose` passed |
| `IF_WSL2` | 1 when running in WSL2 |

### Task Array Hierarchy
```
MINIMAL_TASKS          → base essentials (base-tools, git, yazi, zellij, zsh)
CONSOLE_ONLY_TASKS     → dev tools added at Console tier (fastfetch, glow, nodejs, onefetch)
CONSOLE_TASKS          → MINIMAL + CONSOLE_ONLY
CONSOLE_EXTRA_TASKS    → opt-in extras (docker, nvim, kubectl, dotnet, opencode, …)
DESKTOP_ONLY_TASKS     → GUI-only apps (ghostty, zed)
DESKTOP_TASKS          → CONSOLE + DESKTOP_ONLY
ALL_CONSOLE_TASKS      → CONSOLE + CONSOLE_EXTRA
DESKTOP_EXTRA_TASKS    → CONSOLE_EXTRA + GUI extras (kitty, tabby, vscode, jetbrains-toolbox)
ALL_DESKTOP_TASKS      → DESKTOP + DESKTOP_EXTRA
ALL_TASKS              → deduplicated union of everything (sorted)
```
For exact per-tier membership, read `_scripts/core/_options.sh` or run `./unattended_setup.sh ls`.

### GNU Stow Configuration Directories
Config directories (e.g., `bash/`, `git/`, `nvim/`) mirror `$HOME`. Editing here immediately affects the live symlinked system. `stow_package` helper wraps stow with backup logic.

### AI Tool Configs
Not stowed — deployed imperatively by their respective setup scripts. Files are copied (not symlinked); on re-deploy, opencode configs are **merged** into the existing live config (never a plain overwrite), other files are seeded only if missing.

**`claude-code/`** — deployed by `claude-code-setup.sh` into `~/.claude/`:
- `settings-part.json` — partial settings merged with `jq -s '.[0] * .[1]'`
- `statusline-command.sh` / `statusline-command-win.sh` — ANSI status-line scripts
- `CLAUDE.md` — seeded only if not yet present
- Also installs plugins (`claude-plugins-official`, `adeotek-plugins`) and LSP servers

**`antigravity-cli/`** — deployed by `antigravity-cli-setup.sh` into `~/.gemini/`:
- `settings-part.json` — partial settings merged into `~/.gemini/antigravity-cli/settings.json` with `jq -s '.[0] * .[1]'`
- `statusline.sh` — ANSI status-line script deployed to `~/.gemini/antigravity-cli/statusline.sh` (seeded only if missing)
- `AGENTS.md` — global instructions deployed to `~/.gemini/config/AGENTS.md` (seeded only if missing)
- Also installs configured `ANTIGRAVITY_CLI_PLUGINS` (when non-empty) and LSP servers

**`opencode/`** — deployed by `opencode-setup.sh` into `~/.config/opencode/`:
- `opencode.jsonc` → global config with model, plugins, server, primary-agent defs (`build`, `plan`); on re-run with the override prompt, the template is **merged** into the existing live config (see `opencode/merge-opencode-config.py`) — never a plain overwrite, so local plugins/credentials survive
- `opencode-mem.jsonc` → config for the `opencode-mem` plugin (auto-capture provider, web UI, profile/retention). On override it is merged with `--live-wins`, so live values such as `webServerHost`/`webServerAuth*` are preserved and the template only fills in missing keys
- `AGENTS.md` → system prompt for the primary agent
- `agents/`, `skills/` — agent definitions (incl. `code-review`), skill files. Project-level plugins live in `.opencode/plugins/` (auto-loaded by opencode)

**`pi/`** — deployed by `pi-setup.sh` into `~/.pi/agent/` (plus `~/.pi-lens/`):
- `settings.json` → startup defaults (provider `opencode-go`, model `deepseek-v4.1-flash`, `defaultTools` = the seven built-ins `read`/`bash`/`edit`/`write`/`grep`/`find`/`ls` plus `+codemode` and `+tool_search`, telemetry off); on re-run with the override prompt, the template is **merged** into the existing live config (see `pi/merge-pi-config.py`) — local tweaks and installed packages survive. Runtime state such as `lastChangelogVersion` is deliberately not in the template
- `models.json` → `opencode-go` provider credential only (`${OPENCODE_API_KEY}` from the environment, or `pi /login opencode-go`); on override it is merged with `--live-wins`, so a live `apiKey` is never replaced by the placeholder
- `AGENTS.md`, `APPEND_SYSTEM.md` → global instructions for all pi sessions; seeded only if missing, and backed up (`.bak.<epoch>`) when replaced on an override
- `pi-lens-config.json` → `~/.pi-lens/config.json`; merged on override like the other JSON configs
- `pi-permission-system.config.json` → `~/.pi/agent/extensions/pi-permission-system/config.json`; merged on override
- `hermes-memory-config.json` → memory/consolidation knobs for `pi-hermes-memory`; merged on override
- `skills/` → skills (e.g. `dotnet-unit-testing`, `code-review`, `devops`, `tutor`, `dotnet-backend-expert`); seeded per-skill only if missing. The former pi subagent definitions live here as skills
- `prompts/` → slash-command templates (e.g. `init-agents` → `/init-agents`); seeded only if missing
- `pi update --self` runs on every setup pass; set `PI_SKIP_SELF_UPDATE=1` to skip it

**`moca/`** — deployed by `moca-setup.sh` into `$XDG_CONFIG_HOME/moca/` (or `~/.config/moca/`):
- `config.jsonc` → default config (model/modelHard, built-in provider entries plus a commented Ollama example, shell allowlist, context/log/tui/web/snapshot knobs, commented MCP block); on re-run with the override prompt the template is **merged with `--live-wins`** (see `moca/merge-moca-config.py`) so the `model` saved by `/model`, a custom allowlist and extra providers survive; moca rejects unknown keys, so only documented ones may be added
- `AGENTS.md` → global instructions loaded into every session; seeded only if missing, and on an explicit override replaced (after a `.bak.<epoch>` backup) only if it differs from the template
- `prompts/*.md` → saved slash-command templates (`code-review`, `debug`, `document-code`, `review-and-fix`); seeded only if missing, next to the `/create-command` template moca writes on its own first run
- `skills/` → agent skills (e.g. `dotnet-unit-testing`); seeded per-skill only if missing (a skill that already exists is the user's from then on), replaced only on an explicit override

### ZSH Configurations
`zsh/` config deployed via `zsh-setup.sh`:
- `config.zsh` — plugins (autosuggestions, syntax highlighting, history-substring-search, completions) managed by [antidote](https://antidote.sh) via `zsh_plugins.txt`

Default ZSH prompt: `starship`; bash: `oh-my-posh`.

### Auxiliary Utility Scripts
- `tools/.tools/cc-sessions.sh` — CLI for browsing AI coding session transcripts
- `win-tools/.tools/` — PowerShell utilities for Windows/WSL (firewall rules, port tools, GitHub stats, etc.)

### Local Overrides (untracked)
- `~/.bashrc.local` / `~/.zshrc.local` — shell customizations
- `~/.config/git.user/config` — user git identity (template in `_extra/git.user.config`)

## Code Conventions

- `[[ ]]` for all conditionals (never `[ ]` or `test`); always quote variable expansions
- 2-space indentation; no tabs; Unix LF line endings
- `set -e` is **not** used — check return codes explicitly
- Exit codes: `exit 1` (error), `exit 10` (user cancelled)
- SCREAMING_SNAKE_CASE for globals/arrays; snake_case for functions; kebab-case for files
- Use `local` for function-scoped variables; validate params at the top of functions
- Output helpers: `cecho "color" "msg"`, `decho "color" "msg"` (verbose-only), `aecho [-s] ARRAY "prefix" "color" "pfx_color"` (optional `-s` sorts items alphabetically); interactive helpers: `read_key` (single keypress → `up/down/left/right/space/enter/esc/eof` or literal char), `read_yes_no "prompt" "default"` (sets `REPLY_YN`; keypress on TTY, typed fallback otherwise)
- Key helpers: `install_package`, `stow_package`, `execute_command`, `rename_dir_if_exists`, `rename_file_if_exists`
- Argument parsing: `declare -A ARGS=(["flag"]="")` then `process_args "$@"` — sets `VV`/`DRY_RUN`
- Dry run: guard all side effects with `if [[ "$DRY_RUN" -ne "1" ]]; then … else cecho "yellow" "DRY-RUN: …"; fi`
- Multi-distro: every install script must handle `arch`, `debian|ubuntu|pop`, and `fedora|redhat` via a `case $CURRENT_OS_ID` block
- WSL2 special handling via `IF_WSL2` variable and `enable_wsl_systemd` function

## Script Initialization Pattern
Every `_scripts/core/` script begins with this guard (supports direct execution and sourcing):
```bash
if [[ -z "$RDIR" ]]; then
  if [[ -d "${0%/*}" ]]; then
    RDIR=$(dirname "$(cd "${0%/*}" && pwd)")
  else
    RDIR=$(dirname "$PWD")
  fi
  CDIR="$RDIR/_scripts/core"
  source "$CDIR/_helpers.sh"
fi
```

## Adding a New Package
1. Create `_scripts/core/<name>-install.sh` and/or `<name>-setup.sh`
2. Add to the appropriate tier array(s) in `_options.sh` (see hierarchy above)
3. Add a `TASK_TYPES` entry mapping the name to `"install"` or `"setup"`
4. Optionally add a `TASK_ARGS` entry for default arguments
5. Add a config directory `<name>/` for stowed dotfiles (if applicable)
6. Test with `--dry-run` on all supported distributions

## Commit Message Convention
Format: `[type:scope] description` (e.g., `[fix:config] ghostty config fixes`, `[feat:scripts] helm install script`)

## graphify

This project has a knowledge graph at graphify-out/ with god nodes, community structure, and cross-file relationships.

When the user types `/graphify`, use the installed graphify skill or instructions before doing anything else.

Rules:
- For codebase questions, first run `graphify query "<question>"` when graphify-out/graph.json exists. Use `graphify path "<A>" "<B>"` for relationships and `graphify explain "<concept>"` for focused concepts. These return a scoped subgraph, usually much smaller than GRAPH_REPORT.md or raw grep output.
- Dirty graphify-out/ files are expected after incremental updates; dirty graph files are not a reason to skip graphify. Only skip graphify if the task is about stale or incorrect graph output, or the user explicitly says not to use it.
- If graphify-out/wiki/index.md exists, use it for broad navigation instead of raw source browsing.
- Read graphify-out/GRAPH_REPORT.md only for broad architecture review or when query/path/explain do not surface enough context.
- After modifying code, run `graphify update .` to keep the graph current (AST-only, no API cost).

## Agent Operational Rules

### 1. Verification Before Done
Before declaring any task complete: run `shellcheck`, fix all violations; test with `--dry-run --verbose` before destructive changes.

### 2. Analysis/Plan Phase
For non-trivial changes (cross-file, >10 lines, refactoring, new feature): research → present a plan → wait for approval before writing code. Simple changes (typo, one-liner, docs) may skip.

### 3. General Conduct
- Be concise and direct; use bullet points for plans.
- For errors: include the command, full error output, and proposed fix.
- When uncertain about intent, ask rather than assume.

### 4. Browser Automation
Use `playwright-cli` for browser automation. Prefer headless mode (default) unless a visible browser is explicitly needed.
