#!/bin/bash

###
# .NET install script
###

# Init
if [[ "$(declare -p "ARGS" 2>/dev/null)" =~ "declare -A" ]]; then
  # Reset first, so the --upgrade opt-in of a previous run cannot leak in
  if [[ "${ARGS["unattended"]}" -eq "1" ]]; then
    ARGS["version"]="$OPT_DOTNET_DEFAULT_VERSION"
  else
    ARGS["version"]=""
  fi
  ARGS["upgrade"]=""
else
  declare -A ARGS=(["version"]="" ["upgrade"]="")
fi
if [[ -z "$RDIR" ]]; then
  if [[ -d "${0%/*}" ]]; then
    RDIR=$(dirname "$(cd "${0%/*}" && pwd)")
  else
    RDIR=$(dirname "$PWD")
  fi
  CDIR="$RDIR/_scripts/core";
  source "$CDIR/_helpers.sh"
fi
process_args "$@"

# Helpers

function validate_dotnet_version() {
  if [[ ! "$1" =~ ^[0-9]+\.[0-9]+$ ]]; then
    cecho "red" "ERROR: Invalid .NET version [$1]. Expected major.minor (e.g. 8.0)."
    exit 1
  fi
}

function get_dotnet_version() {
  # Sets ARGS["version"] (from --version or an interactive prompt) and DOTNET_VERSION
  local requested_version="${ARGS["version"]}"
  if [[ -z "$requested_version" ]]; then
    cecho "yellow" -n "Please specify the .NET version to install [$OPT_DOTNET_DEFAULT_VERSION]: "
    read -r requested_version
    if [[ -z "$requested_version" ]]; then
      requested_version="$OPT_DOTNET_DEFAULT_VERSION"
    fi
    ARGS["version"]="$requested_version"
  fi
  validate_dotnet_version "$requested_version"
  DOTNET_VERSION="$requested_version"
}

function dotnet_version_matches() {
  # Compares two versions: 8.0 matches 8.0.404, but 8.0.4 does not match 8.0.40
  local installed_version="${1#v}"
  local requested_version="${2#v}"
  if [[ -z "$installed_version" || -z "$requested_version" ]]; then
    return 1
  fi
  if [[ "$installed_version" == "$requested_version" || "$installed_version" == "$requested_version".* ]]; then
    return 0
  fi
  return 1
}

function dotnet_version_installed() {
  # True when the requested SDK version is listed by the installed dotnet host
  local sdk_version
  if ! command -v dotnet >/dev/null 2>&1; then
    return 1
  fi
  while read -r sdk_version _; do
    if dotnet_version_matches "$sdk_version" "$1"; then
      return 0
    fi
  done < <(dotnet --list-sdks 2>/dev/null)
  return 1
}

function get_dotnet_root() {
  # Prints the root of the active dotnet host: DOTNET_ROOT, the host's SDK
  # location, the resolved binary directory, or the script default
  local dotnet_root sdk_line
  dotnet_root="${DOTNET_ROOT:-}"
  if [[ -z "$dotnet_root" ]] && command -v dotnet >/dev/null 2>&1; then
    sdk_line="$(dotnet --list-sdks 2>/dev/null | head -n 1)"
    if [[ "$sdk_line" =~ \[(.*)/sdk\]$ ]]; then
      dotnet_root="${BASH_REMATCH[1]}"
    fi
    if [[ -z "$dotnet_root" ]]; then
      dotnet_root="$(dirname "$(readlink -f "$(command -v dotnet)")")"
    fi
  fi
  echo "${dotnet_root:-$HOME/.dotnet}"
}

function install_dotnet_with_script() {
  local install_dir="$1"
  local install_script
  local install_flags="--channel $DOTNET_VERSION --install-dir \"$install_dir\""
  local run_prefix="bash"

  if [[ -x "$install_dir/dotnet" ]]; then
    # Keep the newer host binaries when an older SDK is installed alongside
    install_flags="$install_flags --skip-non-versioned-files"
  fi
  if [[ -d "$install_dir" ]]; then
    [[ -w "$install_dir" ]] || run_prefix="sudo bash"
  elif [[ ! -w "$(dirname "$install_dir")" ]]; then
    run_prefix="sudo bash"
  fi

  if [[ "$DRY_RUN" -ne "1" ]]; then
    install_script="$(mktemp /tmp/dotnet-install.XXXXXX.sh)"
    if wget -q https://dotnet.microsoft.com/download/dotnet/scripts/v1/dotnet-install.sh -O "$install_script"; then
      if execute_command "$run_prefix \"$install_script\" $install_flags" "[dotnet] installation done."; then
        # dotnet-install.sh only updates PATH for its own process; make the new root visible to this run
        export PATH="$install_dir:$PATH"
      fi
    else
      cecho "red" "Failed to download dotnet-install.sh."
    fi
    rm -f "$install_script"
  else
    cecho "yellow" "DRY-RUN: wget https://dotnet.microsoft.com/download/dotnet/scripts/v1/dotnet-install.sh -O <tmp>/dotnet-install.sh && $run_prefix <tmp>/dotnet-install.sh $install_flags"
  fi
}

# Guard: skip installation when dotnet is already available.
# Only an explicit request coming from the setup flows (--upgrade, passed by
# setup.sh and unattended_setup.sh) checks the requested SDK version and adds
# it alongside a different installed version; scripts that source this file as
# a dependency keep skipping.
DOTNET_SKIP_INSTALL=0
if command -v dotnet >/dev/null 2>&1; then
  if [[ "${ARGS["upgrade"]}" != "1" ]]; then
    cecho "yellow" "[dotnet] is already present. Skipping installation."
    DOTNET_SKIP_INSTALL=1
  else
    get_dotnet_version
    if dotnet_version_installed "$DOTNET_VERSION"; then
      cecho "green" "[dotnet] SDK [$DOTNET_VERSION] is already present. Skipping installation."
      DOTNET_SKIP_INSTALL=1
    else
      cecho "yellow" "[dotnet] SDK [$DOTNET_VERSION] is not installed. Installing alongside the existing SDKs..."
    fi
  fi
fi

if [[ "$DOTNET_SKIP_INSTALL" -ne "1" ]]; then
  # Install
  get_dotnet_version

  case $CURRENT_OS_ID in
    arch)
      install_package "dotnet-sdk-$DOTNET_VERSION" "_" "_" "aspnet-runtime-$DOTNET_VERSION aspnet-targeting-pack-$DOTNET_VERSION"
      ;;
    debian)
      if [[ "$CURRENT_ARCH" == "aarch64" ]]; then
        cecho "cyan" "Installing [dotnet-sdk-$DOTNET_VERSION]..."
        install_dotnet_with_script "$(get_dotnet_root)"
      else
        source "$CDIR/microsoft-repo-install.sh"
        install_package "dotnet-sdk-$DOTNET_VERSION" "_"
      fi
      ;;
    ubuntu|pop)
      if ! grep -q "dotnet/backports" /etc/apt/sources.list.d/*.list /etc/apt/sources.list.d/*.sources 2>/dev/null; then
        cecho "cyan" "Enabling dotnet backports Ubuntu feed..."
        if [[ "$DRY_RUN" -ne "1" ]]; then
          sudo add-apt-repository -y ppa:dotnet/backports
          sudo apt-get update
        else
          cecho "yellow" "DRY-RUN: sudo add-apt-repository -y ppa:dotnet/backports"
          cecho "yellow" "DRY-RUN: sudo apt-get update"
        fi
      fi
      install_package "dotnet-sdk-$DOTNET_VERSION" "_"
      ;;
    fedora|redhat)
      install_package "dotnet-sdk-$DOTNET_VERSION" "_"
      ;;
    *)
      cecho "red" "Unsupported OS: $CURRENT_OS_ID"
      exit 1
      ;;
  esac

  # A requested install must not report success on a silent no-op: verify the version
  if [[ "$DRY_RUN" -ne "1" ]]; then
    if dotnet_version_installed "$DOTNET_VERSION"; then
      cecho "green" "[dotnet] version check passed: SDK [$DOTNET_VERSION] installed."
    else
      cecho "red" "ERROR: [dotnet] SDK [$DOTNET_VERSION] is not listed by 'dotnet --list-sdks' — the install did not take effect, check the package manager output above."
    fi
  fi

  # Install Adeotek.DevOpsTools package
  if [[ "$DRY_RUN" -ne "1" ]]; then
    dotnet tool install -g Adeotek.DevOpsTools || dotnet tool update -g Adeotek.DevOpsTools
  else
    cecho "yellow" "DRY-RUN: dotnet tool install -g Adeotek.DevOpsTools || dotnet tool update -g Adeotek.DevOpsTools"
  fi
fi
