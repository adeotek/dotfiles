#!/bin/bash

###
# Antigravity CLI (agy) setup script
###

# shellcheck disable=SC1091

# Init
if [[ -z "$RDIR" ]]; then
  if [[ -d "${0%/*}" ]]; then
    RDIR=$(dirname "$(cd "${0%/*}" && pwd)")
  else
    RDIR=$(dirname "$PWD")
  fi
  CDIR="$RDIR/_scripts/core"
  source "$CDIR/_helpers.sh"
fi

# Optional plugins to install/refresh via 'agy plugin install <name-or-path>'
# Examples:
#   "google-cloud-developer"
#   "chrome-devtools-plugin"
declare -a ANTIGRAVITY_CLI_PLUGINS=()

# Install
if ! source "$CDIR/antigravity-cli-install.sh"; then
  cecho "red" "[antigravity-cli] installation failed — skipping configuration."
  return 1
fi

# Install or update configured plugins
if [[ "${#ANTIGRAVITY_CLI_PLUGINS[@]}" -gt 0 ]]; then
  if ! command -v agy >/dev/null 2>&1; then
    cecho "red" "[antigravity-cli] 'agy' executable not found — skipping plugin setup."
  else
    for plugin in "${ANTIGRAVITY_CLI_PLUGINS[@]}"; do
      if agy plugin list 2>/dev/null | grep -Fq "$plugin"; then
        cecho "green" "[antigravity-cli] Plugin $plugin already installed. Refreshing..."
      else
        cecho "cyan" "Installing [antigravity-cli] plugin: $plugin..."
      fi
      if [[ "$DRY_RUN" -ne "1" ]]; then
        if ! agy plugin install "$plugin"; then
          cecho "red" "[antigravity-cli] Failed to install plugin: $plugin"
        fi
      else
        cecho "yellow" "DRY-RUN: agy plugin install $plugin"
      fi
    done
  fi
fi

# Install LSP servers
source "$CDIR/lsp-servers-install.sh"

AGY_CLI_DIR="$HOME/.gemini/antigravity-cli"
AGY_GLOBAL_CONFIG_DIR="$HOME/.gemini/config"

# Configure status line
if [[ "$DRY_RUN" -ne "1" ]]; then
  mkdir -p "$AGY_CLI_DIR"
  if [[ ! -f "$AGY_CLI_DIR/statusline.sh" ]]; then
    if cp "$RDIR/antigravity-cli/user-config/statusline.sh" "$AGY_CLI_DIR/statusline.sh"; then
      chmod +x "$AGY_CLI_DIR/statusline.sh"
      cecho "green" "Status line configured successfully."
    else
      cecho "red" "Failed to copy statusline.sh."
    fi
  else
    cecho "yellow" "Status line script already exists at ~/.gemini/antigravity-cli/statusline.sh"
  fi
else
  cecho "yellow" "DRY-RUN: cp $RDIR/antigravity-cli/user-config/statusline.sh ~/.gemini/antigravity-cli/statusline.sh (if not exists)"
  cecho "yellow" "DRY-RUN: chmod +x ~/.gemini/antigravity-cli/statusline.sh"
fi

# Create global AGENTS.md file if it doesn't exist
if [[ "$DRY_RUN" -ne "1" ]]; then
  mkdir -p "$AGY_GLOBAL_CONFIG_DIR"
  if [[ ! -f "$AGY_GLOBAL_CONFIG_DIR/AGENTS.md" ]]; then
    if cp "$RDIR/antigravity-cli/user-config/AGENTS.md" "$AGY_GLOBAL_CONFIG_DIR/AGENTS.md"; then
      cecho "green" "Global AGENTS.md file created at ~/.gemini/config/AGENTS.md"
    else
      cecho "red" "Failed to create global AGENTS.md file."
    fi
  else
    cecho "yellow" "Global AGENTS.md file already exists at ~/.gemini/config/AGENTS.md"
  fi
else
  cecho "yellow" "DRY-RUN: cp $RDIR/antigravity-cli/user-config/AGENTS.md ~/.gemini/config/AGENTS.md (if not exists)"
fi

# Patch user settings
SETTINGS_FILE="$AGY_CLI_DIR/settings.json"
if [[ "$DRY_RUN" -ne "1" ]]; then
  if [[ -f "$SETTINGS_FILE" ]]; then
    if command -v jq >/dev/null 2>&1 && \
       jq -s '.[0] * .[1]' "$SETTINGS_FILE" "$RDIR/antigravity-cli/user-config/settings-part.json" > "$SETTINGS_FILE.tmp"; then
      mv "$SETTINGS_FILE.tmp" "$SETTINGS_FILE"
      cecho "green" "User settings patched successfully."
    else
      rm -f "$SETTINGS_FILE.tmp"
      cecho "red" "Failed to patch user settings (jq missing or merge failed)."
    fi
  else
    if cp "$RDIR/antigravity-cli/user-config/settings-part.json" "$SETTINGS_FILE"; then
      cecho "green" "User settings file created at $SETTINGS_FILE"
    else
      cecho "red" "Failed to create user settings file at $SETTINGS_FILE"
    fi
  fi
else
  cecho "yellow" "DRY-RUN: Patch $SETTINGS_FILE with $RDIR/antigravity-cli/user-config/settings-part.json using jq"
fi

# Set up RTK and Graphify for Antigravity
setup_rtk_agent antigravity
setup_graphify_agent antigravity
