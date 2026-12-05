#!/usr/bin/env bash
# Antigravity CLI (agy) status line — Linux / WSL
#
# Configure in ~/.gemini/antigravity-cli/settings.json:
#   "statusLine": {
#     "type": "command",
#     "command": "bash ~/.gemini/antigravity-cli/statusline.sh",
#     "enabled": true
#   }
#
# Output — two lines:
#
#   Line 1:  ~/path/to/dir [| branch[*]] | user@host | v1.x.x | Linux|WSL | HH:MM
#   Line 2:  [Plan |] Model [(effort)] [| state] | ctx:45%/1M [| tk:12345] [| tasks:N] [| art:N]

# ── ANSI color helpers ────────────────────────────────────────────────────────
RESET=$'\033[0m'
DIM=$'\033[2m'
LDIM=$'\033[90m'
RED=$'\033[31m'
GREEN=$'\033[32m'
YELLOW=$'\033[33m'
MAGENTA=$'\033[35m'
CYAN=$'\033[36m'
WHITE=$'\033[37m'

# ── Parse JSON input ──────────────────────────────────────────────────────────
INPUT=$(cat)

CWD=""
MODEL_ID=""
MODEL_NAME=""
MODEL_EFFORT=""
VERSION=""
AGENT_STATE=""
PLAN_TIER=""
CTX_TOTAL_IN=0
CTX_TOTAL_OUT=0
CTX_SIZE=0
CTX_USED_PCT=""
VCS_BRANCH=""
VCS_DIRTY=false
ARTIFACT_COUNT=0
TASK_COUNT=0

if command -v jq >/dev/null 2>&1 && [[ -n "$INPUT" ]]; then
  eval "$(printf '%s' "$INPUT" | jq -r '
    "CWD="            + (.workspace.current_dir // .cwd               // ""    | @sh) + "\n" +
    "MODEL_ID="       + (.model.id                                    // ""    | @sh) + "\n" +
    "MODEL_NAME="     + (.model.display_name                          // ""    | @sh) + "\n" +
    "MODEL_EFFORT="   + (.model.effort                                // ""    | @sh) + "\n" +
    "VERSION="        + (.version                                     // ""    | @sh) + "\n" +
    "AGENT_STATE="    + (.agent_state                                 // ""    | @sh) + "\n" +
    "PLAN_TIER="      + (.plan_tier                                   // ""    | @sh) + "\n" +
    "CTX_TOTAL_IN="   + (.context_window.total_input_tokens           // 0     | tostring | @sh) + "\n" +
    "CTX_TOTAL_OUT="  + (.context_window.total_output_tokens          // 0     | tostring | @sh) + "\n" +
    "CTX_SIZE="       + (.context_window.context_window_size          // 0     | tostring | @sh) + "\n" +
    "CTX_USED_PCT="   + (.context_window.used_percentage              | if . == null then "" else tostring end | @sh) + "\n" +
    "VCS_BRANCH="     + (.vcs.branch                                  // ""    | @sh) + "\n" +
    "VCS_DIRTY="      + (.vcs.dirty                                   // false | tostring | @sh) + "\n" +
    "ARTIFACT_COUNT=" + (.artifact_count                              // 0     | tostring | @sh) + "\n" +
    "TASK_COUNT="     + (.task_count // .bg_tasks                     // 0     | tostring | @sh)
  ' 2>/dev/null)"
fi

if [[ -z "$CWD" ]]; then
  CWD="$PWD"
fi

if [[ -z "$VERSION" || "$VERSION" == "unknown" ]]; then
  VERSION=$(agy --version 2>/dev/null | head -1 | awk '{print $NF}')
  VERSION="${VERSION:-unknown}"
fi
VERSION="${VERSION#v}"

# ── Derived values ────────────────────────────────────────────────────────────
CURRENT_TIME=$(date +%H:%M)

OS_TYPE="Linux"
OS_COLOR="$GREEN"
if grep -qi microsoft /proc/version 2>/dev/null; then
  OS_TYPE="WSL"
  OS_COLOR="$MAGENTA"
elif [[ "$OSTYPE" == "msys"* ]] || [[ "$OSTYPE" == "cygwin"* ]]; then
  OS_TYPE="Windows"
  OS_COLOR="$CYAN"
fi

CURRENT_USER="${USER:-$(whoami)}"
HOSTNAME_SHORT="${HOSTNAME:-$(hostname -s)}"

# Fallback to git CLI if vcs.branch wasn't provided in JSON
if [[ -z "$VCS_BRANCH" ]] && [[ -n "$CWD" ]] && command -v git >/dev/null 2>&1; then
  if git -C "$CWD" rev-parse --show-toplevel >/dev/null 2>&1; then
    VCS_BRANCH=$(GIT_OPTIONAL_LOCKS=0 git -C "$CWD" symbolic-ref --short HEAD 2>/dev/null \
                 || GIT_OPTIONAL_LOCKS=0 git -C "$CWD" rev-parse --short HEAD 2>/dev/null)
  fi
fi

# Model color
MODEL_COLOR="$CYAN"
model_lower="${MODEL_ID,,} ${MODEL_NAME,,}"
if [[ "$model_lower" == *"pro"* ]]; then
  MODEL_COLOR="$YELLOW"
elif [[ "$model_lower" == *"flash"* ]]; then
  MODEL_COLOR="$GREEN"
fi

# Percentage -> color
pct_color() {
  local pct="${1%.*}"
  pct="${pct:-0}"
  if (( pct >= 80 )); then
    printf '%s' "$RED"
  elif (( pct >= 50 )); then
    printf '%s' "$YELLOW"
  else
    printf '%s' "$GREEN"
  fi
}

if [[ -z "$CTX_USED_PCT" ]]; then
  CTX_PCT_COLOR="$GREEN"
  CTX_PCT_DISPLAY="--%"
else
  CTX_PCT_COLOR=$(pct_color "$CTX_USED_PCT")
  if [[ "$CTX_USED_PCT" == *"."* ]]; then
    CTX_PCT_DISPLAY=$(printf '%.1f%%' "$CTX_USED_PCT")
  else
    CTX_PCT_DISPLAY="${CTX_USED_PCT}%"
  fi
fi

fmt_ctx_size() {
  local n="$1"
  if (( n >= 1000000 )); then
    printf '%dM' $(( n / 1000000 ))
  elif (( n >= 1000 )); then
    printf '%dK' $(( n / 1000 ))
  else
    printf '%d' "$n"
  fi
}

TOKEN_COUNT=$(( ${CTX_TOTAL_IN:-0} + ${CTX_TOTAL_OUT:-0} ))

CWD_DISPLAY="$CWD"
[[ "$CWD_DISPLAY" == "$HOME"* ]] && CWD_DISPLAY="~${CWD_DISPLAY#"$HOME"}"

# ── Build output ──────────────────────────────────────────────────────────────
SEP="${DIM}|${RESET}"
COLON="${DIM}:${RESET}"
SLASH="${DIM}/${RESET}"
AT="${DIM}@${RESET}"
LPAREN="${DIM}(${RESET}"
RPAREN="${DIM})${RESET}"

# ── LINE 1 ────────────────────────────────────────────────────────────────────
LINE1="${CYAN}${CWD_DISPLAY}${RESET}"

if [[ -n "$VCS_BRANCH" ]]; then
  DIRTY_MARK=""
  [[ "$VCS_DIRTY" == "true" ]] && DIRTY_MARK="${YELLOW}*${RESET}"
  LINE1+=" ${SEP} ${MAGENTA}${VCS_BRANCH}${RESET}${DIRTY_MARK}"
fi

LINE1+=" ${SEP} ${YELLOW}${CURRENT_USER}${RESET}${AT}${WHITE}${HOSTNAME_SHORT}${RESET}"
LINE1+=" ${SEP} ${CYAN}v${VERSION}${RESET}"
LINE1+=" ${SEP} ${OS_COLOR}${OS_TYPE}${RESET}"
LINE1+=" ${SEP} ${WHITE}${CURRENT_TIME}${RESET}"

# ── LINE 2 ────────────────────────────────────────────────────────────────────
LINE2=""
if [[ -n "$PLAN_TIER" ]]; then
  LINE2+="${MAGENTA}${PLAN_TIER}${RESET} ${SEP} "
fi

MODEL_LABEL="${MODEL_NAME:-${MODEL_ID:-unknown}}"
LINE2+="${MODEL_COLOR}${MODEL_LABEL}${RESET}"
if [[ -n "$MODEL_EFFORT" ]]; then
  LINE2+=" ${LPAREN}${LDIM}${MODEL_EFFORT}${RESET}${RPAREN}"
fi

if [[ -n "$AGENT_STATE" && "$AGENT_STATE" != "idle" ]]; then
  case "$AGENT_STATE" in
    error)        STATE_COLOR="$RED" ;;
    reviewing)    STATE_COLOR="$MAGENTA" ;;
    working|tool_use) STATE_COLOR="$YELLOW" ;;
    *)            STATE_COLOR="$CYAN" ;;
  esac
  LINE2+=" ${SEP} ${STATE_COLOR}${AGENT_STATE}${RESET}"
fi

if (( CTX_SIZE > 0 )); then
  CTX_SIZE_FMT=$(fmt_ctx_size "$CTX_SIZE")
  LINE2+=" ${SEP} ${DIM}ctx${RESET}${COLON}${CTX_PCT_COLOR}${CTX_PCT_DISPLAY}${RESET}${SLASH}${CYAN}${CTX_SIZE_FMT}${RESET}"
else
  LINE2+=" ${SEP} ${DIM}ctx${RESET}${COLON}${CTX_PCT_COLOR}${CTX_PCT_DISPLAY}${RESET}"
fi

if (( TOKEN_COUNT > 0 )); then
  LINE2+=" ${SEP} ${DIM}tk${RESET}${COLON}${LDIM}${TOKEN_COUNT}${RESET}"
fi

if (( TASK_COUNT > 0 )); then
  LINE2+=" ${SEP} ${DIM}tasks${RESET}${COLON}${YELLOW}${TASK_COUNT}${RESET}"
fi

if (( ARTIFACT_COUNT > 0 )); then
  LINE2+=" ${SEP} ${DIM}art${RESET}${COLON}${CYAN}${ARTIFACT_COUNT}${RESET}"
fi

printf '%s\n%s\n' "$LINE1" "$LINE2"
