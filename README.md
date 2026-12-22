# AdeoTEK Dotfiles v2

A comprehensive, modular collection of Linux dotfiles and automated installation scripts for setting up development environments across multiple distributions.

[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Distributions](https://img.shields.io/badge/distros-Arch%20%7C%20Debian%20%7C%20Ubuntu%20%7C%20Fedora%20%7C%20RHEL-green.svg)](#supported-distributions)
[![Shell](https://img.shields.io/badge/shell-Bash%20%7C%20ZSH-orange.svg)](#shell-environments)
[![Packages](https://img.shields.io/badge/packages-46-brightgreen.svg)](#available-packages)

## ✨ Features

- 🎯 **Modular Architecture** - 70+ individual installation scripts (46 installable packages) for granular control
- 🐧 **Multi-Distribution** - Supports Arch, Debian, Ubuntu, Pop!OS, Fedora, and RHEL
- 🔧 **GNU Stow** - Symlink-based configuration management
- ⚡ **Interactive & Unattended** - Both modes supported for flexibility
- 🚀 **Comprehensive Tools** - Development tools, CLI utilities, desktop applications, AI coding assistants
- 🔄 **LLM Context Compression** - Headroom proxy automatically compresses AI agent context, reducing token usage by 40-90%
- 🎨 **Shell Configurations** - Bash and advanced ZSH configurations with Oh My Posh/Starship prompts
- 🔒 **WSL2 Support** - Special handling for Windows Subsystem for Linux
- 🧪 **Dry Run & Verbose Modes** - Test installations and debug with detailed output
- 📦 **Package Groups** - Predefined groups (Minimal, Console, Desktop) for quick setup

## 📦 What's Included

### Development Tools
- **Languages**: Node.js (v26), Go (1.27.3), Rust, .NET SDK (11.0), PowerShell
- **Runtime/Version Manager**: mise
- **Cloud/DevOps**: Docker, AWS CLI, GCP CLI, Terraform, Ansible, Helm, kubectl
- **Editors**: Neovim (with custom config), Zed, VS Code, JetBrains Toolbox
- **AI/Code Assistants**: Claude Code, OpenCode, Pi, Hermes Agent, Herdr
- **LLM Context Compression**: Headroom proxy (systemd service, 40-90% token savings)

### CLI Utilities
- **Core**: git, tmux, fzf, ripgrep, bat, fd, eza, zoxide, yazi
- **System**: fastfetch, onefetch, glow, GitHub CLI
- **Package Managers**: Homebrew (Linux), Rustup

### Shell Environments
- **Bash**: Comprehensive configuration with Oh My Posh prompt (default) and Starship support
- **ZSH**: `config.zsh` — plugin management via [antidote](https://antidote.sh) (autosuggestions, syntax highlighting, history-substring-search, completions)
- Default prompt: **Oh My Posh** for Bash, **Starship** for ZSH

### Desktop Applications
- **Terminals**: Ghostty, Kitty, Tabby
- **Editors**: VS Code, Zed, JetBrains Toolbox

### Prompts & Themes
- Oh My Posh (with custom themes)
- Starship (with custom config)
- Nerd Fonts (v3.5.1, CascadiaCode) - patched terminal fonts

## 🚀 Quick Start

### One-Line Installation

```bash
git clone https://github.com/adeotek/dotfiles.git ~/.dotfiles && ~/.dotfiles/setup.sh
```

### Step-by-Step Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/adeotek/dotfiles.git ~/.dotfiles
   cd ~/.dotfiles
   ```

2. **Run the interactive setup:**
   ```bash
   ./setup.sh
   ```

3. **Select installation mode (0-3):**
   - **Manual selection** - Choose specific packages by ID from the list
   - **Minimal** - Essential tools (base-tools, git, yazi, zellij, zsh)
   - **Console** - Minimal + dev tools (fastfetch, glow, nodejs, onefetch, yazi)
   - **Desktop** - Console + desktop apps (ghostty, zed)
   - Modes 2/3 prompt to optionally include the extra packages

   Available flags: `--help` (usage + all flags), `--basic` (numeric package list instead of the interactive selection grid), `--dry-run`, `--verbose`.

### Unattended Installation

For automated setups (CI/CD, provisioning):

```bash
# List all available packages
./unattended_setup.sh ls

# Install specific packages
./unattended_setup.sh --packages <package-1>,<package-2>,<package-3>,...

# Examples:
./unattended_setup.sh --packages base-tools,git,zsh,docker,nodejs
./unattended_setup.sh --packages git,nvim,tmux --verbose
./unattended_setup.sh --packages docker,nodejs --dry-run

# Install an additional .NET SDK alongside the installed/default version
./unattended_setup.sh --packages dotnet --dotnet-version 8.0
```

## 📦 Available Packages

The following packages can be installed individually or in groups:

### Core/Minimal Packages
- **base-tools** - Essential CLI utilities (fzf, ripgrep, bat, fd, eza, zoxide, etc.)
- **git** - Git configuration with custom aliases and settings
- **zellij** - Terminal multiplexer/workspace manager with custom layout
- **yazi** - Modern file manager
- **zsh** - Z shell with antidote-managed plugins and Starship prompt

### Development Languages & Runtimes
- **nodejs** - Node.js runtime (v26, configurable)
- **golang** - Go programming language (v1.27.3)
- **dotnet** - .NET SDK (v11.0 default; `--dotnet-version <ver>` installs another version alongside)
- **rustup** - Rust toolchain installer
- **uv** - Python package and project manager (Astral)
- **mise** - Polyglot runtime/version manager
- **powershell** - PowerShell cross-platform shell

### Cloud & DevOps Tools
- **docker** - Container platform
- **ansible** - Automation and configuration management
- **terraform** - Infrastructure as Code
- **aws-cli** - Amazon Web Services CLI
- **gcp-cli** - Google Cloud Platform CLI
- **helm** - Kubernetes package manager
- **kubectl** - Kubernetes CLI

### Editors & IDEs
- **nvim** - Neovim with custom configuration
- **zed** - Zed code editor
- **vscode** - Visual Studio Code
- **jetbrains-toolbox** - JetBrains development tools manager

### Terminal Emulators
- **ghostty** - Fast, native terminal emulator (Desktop tier)
- **kitty** - GPU-accelerated terminal emulator (Desktop Extra)
- **tabby** - Modern terminal application (Desktop Extra)

### System & Display Tools
- **fastfetch** - System information display
- **onefetch** - Git repository information display
- **glow** - Markdown renderer for the terminal

### Developer Tools
- **github-cli** - GitHub command-line interface
- **tmux** - Terminal multiplexer configuration
- **tools** - Custom scripts and tools bundle
- **claude-code** - Claude AI coding assistant
- **antigravity-cli** - Google Antigravity CLI (`agy`) coding assistant
- **opencode** - OpenCode configuration
- **pi** - PI coding agent (minimal, extensible terminal coding harness)
- **headroom** - LLM context compression proxy (systemd service, supports OpenAI, Anthropic, OpenRouter, OpenCode Zen, Google Gemini, GitHub Copilot)
- **hermes** - Hermes Agent AI coding assistant (Nous Research)
- **herdr** - Herdr agent configuration and shell completions
- **moca** - MO Coding Agent (minimal, token-efficient, provider-agnostic Go coding agent; default config + code-review/debug/document-code/review-and-fix slash commands + csharp-15 and dotnet-unit-testing skills)
- **graphify** - Knowledge-graph tool for codebases (PyPI: graphifyy, includes Claude Code skill)
- **rtk** - CLI output compression/toolkit (installed via Homebrew)
- **playwright** - Playwright CLI for browser automation (used by AI tools)
- **lsp-servers** - Language servers for languages present on the machine (used by AI agents and editors)

### LLM Provider Support

Headroom supports all major LLM providers through its configurable proxy:
- **OpenAI** — native via `OPENAI_BASE_URL`
- **Anthropic** — native via `ANTHROPIC_BASE_URL`
- **OpenRouter** — via `--backend openrouter`
- **OpenCode Zen** — OpenAI-compatible endpoint
- **Google Gemini / Vertex AI** — via `--backend vertex_ai`
- **GitHub Copilot** — via `headroom wrap copilot`

### Shells & Prompts (installable packages)
- **bash** - Bash shell configuration with Oh My Posh or Starship prompt
- **oh-my-posh** - Oh My Posh prompt with custom themes
- **starship** - Starship prompt with custom config
- **homebrew** - Homebrew package manager for Linux
- **nerd-fonts** - Nerd Fonts installer (v3.5.1, CascadiaCode)

### Package Groups

Packages are organized into logical tiers (source of truth: `_scripts/core/_options.sh`):

- **Minimal**: `base-tools,git,yazi,zellij,zsh`
- **Console**: Minimal + `fastfetch,glow,nodejs,onefetch,yazi`
- **Desktop**: Console + `ghostty,zed`
- **Console Extra**: opt-in extras (docker, nvim, tmux, starship, AI tools, …)
- **Desktop Extra**: Console Extra + `kitty,tabby,vscode,jetbrains-toolbox`
- **All Console**: Console + Console Extra
- **All Desktop**: Desktop + Desktop Extra

To see the complete, current list of available packages:
```bash
./unattended_setup.sh ls
```

## 📁 Project Structure

```
dotfiles/
├── setup.sh                    # Interactive setup script
├── unattended_setup.sh         # Automated setup script
├── update.sh                   # Update installed tools
├── _scripts/
│   ├── core/                   # 70+ modular install/setup scripts
│   │   ├── _helpers.sh         # Shared functions library
│   │   ├── _options.sh         # Package definitions
│   │   ├── *-install.sh        # Tool installation scripts
│   │   └── *-setup.sh          # Configuration setup scripts
│   └── wsl-setup-fedora-dev.sh # Fedora WSL automated setup script
├── bash/                       # Bash configuration
│   └── .config/bash/
│       └── config.bash
├── zsh/                        # ZSH configuration
│   ├── README.md               # ZSH documentation
│   └── .config/zsh/
│       ├── config.zsh          # ZSH config (antidote plugins)
│       └── zsh_plugins.txt     # Antidote plugin list
├── claude-code/                # Claude Code configuration
├── antigravity-cli/            # Antigravity CLI (agy) configuration
├── headroom/                   # Headroom LLM compression proxy (service + model config)
├── hermes/                     # Hermes Agent AI coding assistant (config template)
├── herdr/                      # Herdr agent configuration
├── git/                        # Git configuration
├── nvim/                       # Neovim configuration
├── tmux/                       # Tmux configuration
├── zellij/                     # Zellij multiplexer config
├── tools/                      # Curated CLI tools config
├── win-tools/                  # Windows-side tools config
├── paseo/                      # Paseo agent-orchestrator daemon config template (not stowed)
├── kitty/                      # Kitty terminal config
├── tabby/                      # Tabby terminal config
├── zed/                        # Zed editor config
├── starship/                   # Starship prompt config
├── oh-my-posh/                 # Oh My Posh themes
├── yazi/                       # Yazi file manager config
├── fastfetch/                  # Fastfetch system info config
├── opencode/                   # OpenCode configuration
├── pi/                         # Pi coding agent configuration
├── moca/                       # moca (MO Coding Agent) configuration + prompt templates + skills
├── docs/                       # Project documentation
└── _extra/                     # Additional configs & templates
```

## 🔧 Configuration Management

This project uses **GNU Stow** for symlink-based configuration management:

- Configurations are organized in separate directories (bash/, git/, nvim/, etc.)
- Each directory can be "stowed" independently to `$HOME`
- Easy to enable/disable individual configs
- No file copying - uses symlinks for instant updates
- Simple backup and version control
- Existing configurations are automatically backed up with `.bak` extension

### How It Works

When you install a package like `git` or `bash`, the setup script:
1. Backs up any existing configuration files
2. Creates symlinks from `~/.dotfiles/<package>/` to `$HOME`
3. Preserves your ability to customize with local override files

Example: Installing bash configuration:
- `bash-setup.sh` appends `source ~/.config/bash/config.bash` to `~/.bashrc` (no symlink is created)
- `~/.bashrc.local` → your local customizations (not tracked by git)

## 📋 Supported Distributions

| Distribution | Versions | Status |
|-------------|----------|--------|
| Arch Linux | Rolling | ✅ Fully Supported |
| Debian | 11+, 12, 13 | ✅ Fully Supported |
| Ubuntu | 22.04, 24.04, 25.04+ | ✅ Fully Supported |
| Pop!_OS | 22.04+ | ✅ Fully Supported |
| Fedora | 40+ | ✅ Fully Supported |
| RHEL | 9+ | ✅ Fully Supported |
| WSL2 | All supported distros | ✅ Special WSL2 support** |

** Special WSL2 support:
- see `_scripts/wsl-setup-fedora-dev.sh` for a turnkey Fedora WSL setup (`--help` for options)
- run the WSL2 setup script directly from the repository:
```bash
bash <(curl -fsSL https://raw.githubusercontent.com/adeotek/dotfiles/main/_scripts/wsl-setup-fedora-dev.sh) --help
```

## 🎯 Update System and Installed Tools

```bash
./update.sh
```

This will:
- Update system packages (apt, dnf, pacman, etc.)
- Update Flatpak packages
- Update Homebrew packages
- Update npm global packages
- Update uv (self-update + tool upgrades)
- Update oh-my-posh

## 🛠️ Customization

### Local Overrides

Create local configuration files that won't be tracked by git:

- `~/.bashrc.local` - Local bash customizations
- `~/.zshrc.local` - Local zsh customizations
- `~/.config/git.user/config` - User-specific git config

### Default Versions

The following default versions are configured (see `_scripts/core/_options.sh`):

- Node.js: v26 (all distributions)
- .NET SDK: v11.0
- Go: v1.27.3
- Nerd Fonts: v3.5.1 (CascadiaCode)
- Bash Prompt: Oh My Posh
- ZSH Prompt: Starship

### Modify Installation Options

Edit `_scripts/core/_options.sh` to change default versions, installation modes, or add new packages.

## 🐚 Changing Your Default Shell

### Switch to ZSH

1. **Install ZSH** if not already present:
   ```bash
   # Debian/Ubuntu/Pop!_OS
   sudo apt install zsh

   # Fedora/RHEL
   sudo dnf install zsh

   # Arch
   sudo pacman -S zsh
   ```

2. **Change your login shell:**
   ```bash
   chsh -s $(which zsh)
   ```

3. **Log out and back in** (or start a new terminal session) for the change to take effect.

4. **Set up the ZSH configuration** via the dotfiles installer:
   ```bash
   ./unattended_setup.sh --packages zsh
   ```
   This uses Starship as the default prompt. The prompt can only be changed via the
   interactive `./setup.sh` (the `--prompt` flag belongs to the zsh/bash setup scripts,
   not to `unattended_setup.sh`).

### Switch to Bash

1. **Change your login shell:**
   ```bash
   chsh -s $(which bash)
   ```

2. **Log out and back in** for the change to take effect.

3. **Set up the Bash configuration** via the dotfiles installer:
   ```bash
   ./unattended_setup.sh --packages bash
   ```
   This uses Oh My Posh as the default prompt. The prompt can only be changed via the
   interactive `./setup.sh` (the `--prompt` flag belongs to the zsh/bash setup scripts,
   not to `unattended_setup.sh`).

### Notes

- `chsh` changes your **login shell** — the shell started when you open a terminal or log in.
- In WSL2, you may need to set the default shell via your Windows Terminal profile or by editing `/etc/passwd` directly if `chsh` is not available.
- Verify the change took effect with: `echo $SHELL`

## 💡 Common Use Cases

### Developer Workstation Setup
```bash
# Full development environment with Docker, Node.js, and Python
./unattended_setup.sh --packages base-tools,git,bash,tmux,nvim,docker,nodejs,uv,github-cli
```

### DevOps Engineer Setup
```bash
# Infrastructure and cloud tools
./unattended_setup.sh --packages base-tools,git,bash,docker,ansible,terraform,aws-cli,gcp-cli,kubectl
```

### Minimal Console Setup
```bash
# Lightweight setup for servers
./unattended_setup.sh --packages base-tools,git,bash,tmux
```

### Frontend Developer Setup
```bash
# Web development environment
./unattended_setup.sh --packages base-tools,git,bash,nodejs,vscode,github-cli
```

### .NET Developer Setup
```bash
# .NET development environment
./unattended_setup.sh --packages base-tools,git,bash,dotnet,vscode,github-cli
```

### Desktop Environment Setup
```bash
# Full desktop
./unattended_setup.sh --packages base-tools,git,bash,kitty,zed,vscode
```

## 🧪 Testing

### Dry Run Mode

Test what would be installed without making changes:

```bash
./unattended_setup.sh --packages git,nvim,tmux --dry-run
```

### Verbose Mode

Enable verbose output for debugging:

```bash
./unattended_setup.sh --packages docker,nodejs --verbose

# Combine flags
./unattended_setup.sh --packages uv,golang --verbose --dry-run
```

## 🔍 Quick Reference

### Essential Commands

```bash
# List all available packages
./unattended_setup.sh ls

# Interactive installation with menu
./setup.sh

# Show usage and all flags
./setup.sh --help
./unattended_setup.sh --help

# Install specific packages
./unattended_setup.sh --packages git,bash,tmux,nvim

# Test installation (dry run)
./unattended_setup.sh --packages docker,nodejs --dry-run

# Verbose output for debugging
./unattended_setup.sh --packages uv --verbose

# Update all installed tools
./update.sh
```

### Configuration Locations

- **Bash**: `~/.config/bash/config.bash` (sourced from `~/.bashrc`)
- **ZSH**: `~/.config/zsh/config.zsh`
- **Git**: `~/.config/git/config` (user settings in `~/.config/git.user/config`)
- **Neovim**: `~/.config/nvim/`
- **Tmux**: `~/.config/tmux/tmux.conf`
- **Kitty**: `~/.config/kitty/kitty.conf`
- **Yazi**: `~/.config/yazi/`
- **Oh My Posh**: `~/.config/oh-my-posh/` (themes: `gbs.omp.yaml`, `gbs-text.omp.yaml`)
- **Headroom**: `~/.config/headroom/proxy.env` (provider config), `~/.headroom/models.json` (model limits + pricing)
- **Headroom Stats**: `http://localhost:8787/stats` (live compression stats; `/health` for service health)

### Local Override Files

These files are ignored by git and allow personal customizations:

- `~/.bashrc.local` - Local bash configuration
- `~/.zshrc.local` - Local ZSH configuration  
- `~/.config/git.user/config` - User-specific git settings (name, email, etc.)

## 🤝 Contributing

Contributions are welcome! Please feel free to submit issues or pull requests.

### Development

When adding new installation scripts:

1. Follow the existing script structure
2. Use the helper functions from `_scripts/core/_helpers.sh`
3. Support all major distributions (or clearly document limitations)
4. Add dry-run and verbose mode support
5. Test on multiple distributions
6. Add the package to `_options.sh` in the appropriate tier array(s)
7. Map the task type (`install` or `setup`) in the `TASK_TYPES` associative array
8. Optionally add default arguments in the `TASK_ARGS` associative array (e.g. `--prompt starship`)

For detailed coding guidelines for AI agents and developers, see [AGENTS.md](AGENTS.md).

### Code Style

- Use shellcheck for linting
- Quote all variable expansions: `"$variable"`
- Use `[[ ]]` for conditionals, not `[ ]`
- Use 2 spaces for indentation (no tabs)
- Add comprehensive error handling
- Support `--verbose` and `--dry-run` flags
- Use helper functions: `cecho`, `decho`, `install_package`, `stow_package`

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

## 🐛 Troubleshooting

### Common Issues

**Permission Denied**
```bash
# Make scripts executable
chmod +x setup.sh unattended_setup.sh update.sh
```

**Package Not Found**
```bash
# Verify package name
./unattended_setup.sh ls
```

**Stow Conflicts**
```bash
# Existing configs are automatically backed up with .bak extension
# To manually remove stowed configs:
cd ~/.dotfiles
stow -D bash  # Unstow bash config
```

**System Update Fails**
```bash
# Update manually first
sudo apt update && sudo apt upgrade  # Debian/Ubuntu
sudo dnf update  # Fedora/RHEL
sudo pacman -Syu  # Arch
```

### Getting Help

For detailed error information, use verbose mode:
```bash
./unattended_setup.sh --packages <package> --verbose
```

Check individual script logs in verbose mode for specific issues.

## 🙏 Acknowledgments

- Inspired by various dotfiles repositories across the GitHub community
- Built with insights from Oh-My-Zsh, Prezto, and other shell frameworks
- Special thanks to the creators of all the amazing tools included
- Icons and terminal themes from Nerd Fonts project

---

**Note**: These dotfiles are personalized for development workflows but designed to be easily customizable. Feel free to fork and adapt to your needs!
