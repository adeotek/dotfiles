#!/bin/bash

###
# graphify install script
# Installs graphify (PyPI: graphifyy) via uv and registers the Claude Code skill
# https://github.com/safishamsi/graphify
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
cecho "cyan" "Installing [graphify]..."

# Ensure uv is available
if ! command -v uv >/dev/null 2>&1; then
  source "$CDIR/uv-install.sh"
fi

# graphify requires Python 3.10+
PYTHON_VERSION="3.13"
if command -v python3 >/dev/null 2>&1; then
  current_python_minor=$(python3 -c 'import sys; print(sys.version_info.minor)')
  current_python_major=$(python3 -c 'import sys; print(sys.version_info.major)')
  if [[ "$current_python_major" -lt 3 ]] || [[ "$current_python_major" -eq 3 && "$current_python_minor" -lt 10 ]]; then
    cecho "yellow" "Detected Python ${current_python_major}.${current_python_minor}; graphify requires Python 3.10+."
    cecho "cyan" "Installing Python $PYTHON_VERSION via uv for graphify..."
    if [[ "$DRY_RUN" -ne "1" ]]; then
      uv python install "$PYTHON_VERSION"
    else
      cecho "yellow" "DRY-RUN: uv python install $PYTHON_VERSION"
    fi
  fi
fi

# Install graphifyy (PyPI name) with optional extras for MCP, Neo4j, PDF, and watch mode
if command -v graphify >/dev/null 2>&1; then
  cecho "yellow" "[graphify] is already present. Updating it..."
  if [[ "$DRY_RUN" -ne "1" ]]; then
    uv tool upgrade graphifyy
  else
    cecho "yellow" "DRY-RUN: uv tool upgrade graphifyy"
  fi
else
  if [[ "$DRY_RUN" -ne "1" ]]; then
    uv tool install --python "python${PYTHON_VERSION}" 'graphifyy[all]'
    cecho "green" "[graphify] package installation done."
  else
    cecho "yellow" "DRY-RUN: uv tool install --python python${PYTHON_VERSION} 'graphifyy[all]'"
  fi
fi

# Register the Claude Code skill (~/.claude/skills/graphify/SKILL.md)
if command -v claude >/dev/null 2>&1; then
  if [[ "$DRY_RUN" -ne "1" ]]; then
    if graphify install --platform claude; then
      cecho "green" "[claude] graphify skill registered."
    else
      cecho "red" "Failed to register graphify skill for Claude Code."
    fi
  else
    cecho "yellow" "DRY-RUN: graphify install --platform claude"
  fi
fi

# Register the Antigravity skill (~/.gemini/antigravity/skills/graphify/SKILL.md)
if command -v agy >/dev/null 2>&1 || [[ -d "$HOME/.gemini/antigravity" ]]; then
  if [[ "$DRY_RUN" -ne "1" ]]; then
    if graphify install --platform antigravity; then
      cecho "green" "[antigravity] graphify skill registered."
    else
      cecho "red" "Failed to register graphify skill for Antigravity."
    fi
  else
    cecho "yellow" "DRY-RUN: graphify install --platform antigravity"
  fi
fi

# Register the OpenCode skill and command
if command -v opencode >/dev/null 2>&1; then
  if [[ "$DRY_RUN" -ne "1" ]]; then
    graphify install --platform opencode
    cecho "green" "[opencode] graphify skill registered."
  else
    cecho "yellow" "DRY-RUN: graphify install --platform opencode"
  fi
  if [[ ! -f "$HOME/.config/opencode/commands/graphify.md" ]]; then
    if [[ "$DRY_RUN" -ne "1" ]]; then
      mkdir -p "$HOME/.config/opencode/commands"
      tee <<'EOF' > "$HOME/.config/opencode/commands/graphify.md"
---
description: Build, query, and manage a knowledge graph of any codebase, repo, or document set
---

You MUST load the graphify skill via the skill tool before doing anything else. Then follow the skill's instructions exactly to process the user's request.

Arguments: $ARGUMENTS
EOF
      cecho "green" "[opencode] graphify command registered."
    else
      cecho "yellow" "DRY-RUN: Create $HOME/.config/opencode/commands/graphify.md with graphify command definition"
    fi
  fi
fi

# Register the PI skill and prompt
if command -v pi >/dev/null 2>&1; then
  if [[ "$DRY_RUN" -ne "1" ]]; then
    if graphify install --platform pi; then
      cecho "green" "[pi] graphify skill registered."
    else
      cecho "red" "Failed to register graphify skill for Pi."
    fi
  else
    cecho "yellow" "DRY-RUN: graphify install --platform pi"
  fi
  if [[ ! -f "$HOME/.pi/agent/prompts/graphify.md" ]]; then
    if [[ "$DRY_RUN" -ne "1" ]]; then
      mkdir -p "$HOME/.pi/agent/prompts"
      tee <<'EOF' > "$HOME/.pi/agent/prompts/graphify.md"
---
description: Build, query, and manage a knowledge graph of any codebase, repo, or document set
argument-hint: "[path or question]"
---

You MUST load the graphify skill before doing anything else. Then follow the skill's instructions exactly to process the user's request.

Arguments: $ARGUMENTS
EOF
      cecho "green" "[pi] graphify prompt registered."
    else
      cecho "yellow" "DRY-RUN: Create $HOME/.pi/agent/prompts/graphify.md with graphify prompt definition"
    fi
  fi
fi

# Register the Hermes skill (~/.hermes/skills/graphify/SKILL.md)
if command -v hermes >/dev/null 2>&1 || [[ -d "$HOME/.hermes" ]]; then
  if [[ "$DRY_RUN" -ne "1" ]]; then
    if graphify install --platform hermes; then
      cecho "green" "[hermes] graphify skill registered."
    else
      cecho "red" "Failed to register graphify skill for Hermes."
    fi
  else
    cecho "yellow" "DRY-RUN: graphify install --platform hermes"
  fi
fi

# Verify
if [[ "$DRY_RUN" -ne "1" ]]; then
  if command -v graphify >/dev/null 2>&1; then
    cecho "green" "[graphify] $(graphify --version 2>/dev/null || echo 'installed') successfully."
  else
    cecho "red" "[graphify] installation failed — 'graphify' command not found after install."
    exit 1
  fi
else
  cecho "yellow" "DRY-RUN: graphify --version"
fi
