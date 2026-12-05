#!/bin/bash

###
# Antigravity CLI (agy) install script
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

# Install or upgrade
cecho "cyan" "Installing [antigravity-cli]..."

if command -v agy >/dev/null 2>&1; then
  cecho "yellow" "[antigravity-cli] is already present. Upgrading to the latest version..."
  if [[ "$DRY_RUN" -ne "1" ]]; then
    if ! agy update; then
      cecho "red" "[antigravity-cli] upgrade failed."
      return 1
    fi
    cecho "green" "[antigravity-cli] upgrade done."
  else
    cecho "yellow" "DRY-RUN: agy update"
  fi
else
  if [[ "$DRY_RUN" -ne "1" ]]; then
    if ! (set -o pipefail; curl -fsSL https://antigravity.google/cli/install.sh | bash); then
      cecho "red" "[antigravity-cli] installation failed."
      return 1
    fi
    cecho "green" "[antigravity-cli] installation done."
  else
    cecho "yellow" "DRY-RUN: curl -fsSL https://antigravity.google/cli/install.sh | bash"
  fi
fi
