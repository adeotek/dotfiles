#!/bin/bash

###
# rtk setup script
###

# Init
if [[ -z "$RDIR" ]]; then
  if [[ -d "${0%/*}" ]]; then
    RDIR=$(dirname "$(cd "${0%/*}" && pwd)")
  else
    RDIR=$(dirname "$PWD")
  fi
  CDIR="$RDIR/_scripts/core";
  source "$CDIR/_helpers.sh"
fi

# Install
source "$CDIR/rtk-install.sh"

# Setup
if [[ "$DRY_RUN" -ne "1" ]] && ! command -v rtk >/dev/null 2>&1; then
  cecho "red" "ERROR: [rtk] executable not found after install. Skipping rtk setup."
  exit 1
fi
if [[ "$DRY_RUN" -eq "1" ]] && ! command -v rtk >/dev/null 2>&1; then
  cecho "yellow" "DRY-RUN: rtk not installed — remaining rtk steps are printed only."
fi

# Systemd-supervised processes (e.g. the Hermes gateway) run with a fixed PATH
# that omits Homebrew's bin dir, so rtk hooks never register for them. Expose
# rtk through ~/.local/bin (always on the user PATH).
if [[ "$DRY_RUN" -ne "1" ]]; then
  if command -v rtk >/dev/null 2>&1 && command -v brew >/dev/null 2>&1; then
    RTK_BIN="$(brew --prefix rtk 2>/dev/null)/bin/rtk"
    if [[ -n "$RTK_BIN" && -x "$RTK_BIN" ]]; then
      mkdir -p "$HOME/.local/bin"
      ln -sf "$RTK_BIN" "$HOME/.local/bin/rtk"
      cecho "green" "[rtk] symlinked to ~/.local/bin/rtk (systemd PATH visibility)."
    else
      cecho "yellow" "[rtk] could not resolve brew rtk binary — skipping symlink."
    fi
  fi
else
  cecho "yellow" "DRY-RUN: ln -sf \$(brew --prefix rtk)/bin/rtk $HOME/.local/bin/rtk"
fi

## Disable rtk telemetry
if [[ "$DRY_RUN" -ne "1" ]]; then
  rtk telemetry disable
else
  cecho "yellow" "DRY-RUN: rtk telemetry disable"
fi

if command -v opencode &> /dev/null; then
  cecho "yellow" "Setting up rtk for opencode..."
  if [[ "$DRY_RUN" -ne "1" ]]; then
    # --opencode also wires Claude Code, which offers to download rtk-proxy;
    # the env var makes rtk skip that prompt as if answered No.
    RTK_ONRAMP_DISABLED=1 rtk init -g --opencode
  else
    cecho "yellow" "DRY-RUN: RTK_ONRAMP_DISABLED=1 rtk init -g --opencode"
  fi
else
  cecho "yellow" "opencode is not installed. Skipping rtk opencode setup."
fi

if command -v pi &> /dev/null; then
  cecho "yellow" "Setting up rtk for pi..."
  if [[ "$DRY_RUN" -ne "1" ]]; then
    rtk init -g --agent pi
  else
    cecho "yellow" "DRY-RUN: rtk init -g --agent pi"
  fi
else
  cecho "yellow" "pi is not installed. Skipping rtk pi setup."
fi

if command -v claude &> /dev/null; then
  cecho "yellow" "Setting up rtk for claude..."
  if [[ "$DRY_RUN" -ne "1" ]]; then
    rtk init -g --auto-patch
  else
    cecho "yellow" "DRY-RUN: rtk init -g --auto-patch"
  fi
else
  cecho "yellow" "claude is not installed. Skipping rtk claude setup."
fi

if command -v hermes &> /dev/null; then
  cecho "yellow" "Setting up rtk for hermes..."
  if [[ "$DRY_RUN" -ne "1" ]]; then
    rtk init --agent hermes
  else
    cecho "yellow" "DRY-RUN: rtk init --agent hermes"
  fi
else
  cecho "yellow" "hermes is not installed. Skipping rtk hermes setup."
fi

if command -v agy &> /dev/null || [[ -d "$HOME/.gemini/antigravity" ]] || [[ -d "$HOME/.gemini/antigravity-cli" ]]; then
  cecho "yellow" "Setting up rtk for antigravity..."
  if [[ "$DRY_RUN" -ne "1" ]]; then
    rtk init -g --agent antigravity
  else
    cecho "yellow" "DRY-RUN: rtk init -g --agent antigravity"
  fi
else
  cecho "yellow" "antigravity is not installed. Skipping rtk antigravity setup."
fi

cecho "green" "rtk setup completed successfully."
