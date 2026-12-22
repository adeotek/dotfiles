#!/bin/bash

###
# Update AI tools (claude, agy, opencode, pi, moca, paseo, graphify, rtk) and their plugins/extensions
# Usage: ./ai-tools-update.sh [--dry-run]
###

# Init
if [[ -d "${0%/*}" ]]; then
  RDIR="$(cd "${0%/*}" && pwd)"
else
  RDIR="$PWD"
fi
CDIR="$RDIR/_scripts/core"
# shellcheck disable=SC1091
source "$CDIR/_helpers.sh"

FAILED=()

# run "<tool>" cmd args... — prints and runs the command, records failures
run() {
  local tool="$1"
  shift
  echo "  \$ $*"
  [[ "$DRY_RUN" -eq "1" ]] && return 0
  "$@" || { echo "  !! failed: $*"; FAILED+=("$tool: $*"); }
}

has() { command -v "$1" >/dev/null 2>&1; }

has_antigravity() {
  has agy || [[ -d "$HOME/.gemini/antigravity" ]] || [[ -d "$HOME/.gemini/antigravity-cli" ]]
}

section() { echo; echo "==> $1"; }

if has claude; then
  section "claude"
  run claude claude update
  run claude claude plugin marketplace update
  if has jq; then
    while IFS= read -r plugin; do
      run claude claude plugin update "$plugin"
    # synced and builtin plugins are not updatable
    done < <(claude plugin list --json 2>/dev/null | jq -r '.[].id | select((endswith("@synced") or endswith("@builtin")) | not)')
  else
    echo "  jq not found — skipping plugin updates"
  fi
fi

if has agy; then
  section "agy"
  run agy agy update
fi

if has opencode; then
  section "opencode"
  run opencode opencode upgrade
  run opencode opencode plugin update
fi

if has pi; then
  section "pi"
  run pi pi update --all
fi

if has moca; then
  section "moca"
  run moca moca update
  run moca moca update skills
fi

if has paseo; then
  section "paseo"
  if has npm; then
    NPM_CMD=(sudo env "PATH=$PATH" npm)
    # dry-run: show the planned update without running the sudo check
    if [[ "$DRY_RUN" -eq "1" ]] || "${NPM_CMD[@]}" list -g --depth=0 2>/dev/null | grep -q '@getpaseo/cli'; then
      run paseo "${NPM_CMD[@]}" install -g --allow-scripts=esbuild,node-pty @getpaseo/cli
      if has systemctl && [[ -f "$HOME/.config/systemd/user/paseo-daemon.service" ]]; then
        run paseo systemctl --user restart paseo-daemon
      else
        echo "  paseo-daemon systemd user unit not found — skipping restart"
      fi
    else
      echo "  paseo not installed system-wide — skipping update"
    fi
  else
    echo "  npm not found — skipping paseo update"
  fi
fi

if has graphify; then
  section "graphify"
  if has uv; then
    run graphify uv tool upgrade graphifyy
  else
    echo "  uv not found — skipping package upgrade"
  fi
  # Re-register the graphify skill for every installed agent (moca has no integration)
  if has claude; then
    if ! setup_graphify_agent claude true; then
      FAILED+=("graphify: graphify install --platform claude")
    fi
  fi
  if has_antigravity; then
    run graphify graphify install --platform antigravity
  fi
  if has opencode; then
    run graphify graphify install --platform opencode
  fi
  if has pi; then
    run graphify graphify install --platform pi
  fi
  if has hermes; then
    run graphify graphify install --platform hermes
  fi
fi

if has rtk; then
  section "rtk"
  if has brew; then
    run rtk brew upgrade rtk
  else
    echo "  brew not found — skipping"
  fi
  # Re-apply the rtk hooks/plugins for every installed agent (moca has no integration)
  if has claude; then
    if ! setup_rtk_agent claude true; then
      FAILED+=("rtk: rtk init -g --auto-patch")
    fi
  fi
  if has_antigravity; then
    run rtk rtk init -g --agent antigravity
  fi
  if has opencode; then
    # --opencode also wires Claude Code, which offers to download rtk-proxy;
    # the env var makes rtk skip that prompt as if answered No.
    run rtk env RTK_ONRAMP_DISABLED=1 rtk init -g --opencode
  fi
  if has pi; then
    run rtk rtk init -g --agent pi
  fi
  if has hermes; then
    run rtk rtk init --agent hermes
  fi
fi

echo
if [[ ${#FAILED[@]} -gt 0 ]]; then
  echo "Failures:"
  printf '  - %s\n' "${FAILED[@]}"
  exit 1
fi
echo "AI tools update done."
