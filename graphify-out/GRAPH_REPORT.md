# Graph Report - .dotfiles  (2026-12-27)

## Corpus Check
- 219 files · ~105,910 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 44 file(s) not represented in the graph (top: (none) 8, .toml 8, .service 6)

## Summary
- 2183 nodes · 2771 edges · 223 communities (171 shown, 52 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 183 edges (avg confidence: 0.59)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `293e5a8e`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- git-authors-cleanup.sh
- homebrew-install.sh
- Dotfiles README
- wsl-setup-fedora-dev.sh
- statusline-command.sh
- _options.sh
- merge-opencode-config.py
- pi-lens-config.json
- AGENTS.md — Operational Rules for AI Agents
- bash
- claude-code-setup.sh
- AdeoTEK Scripting Best Practices (Strictly Enforced)
- config.bash
- kitty-install.sh
- cc-sessions.sh
- uv-install.sh
- install_package
- dotnet-unit-testing Skill (opencode)
- Run-LocalWinEnvSetup.ps1
- headroom-uninstall.sh
- setup.sh
- Get-GitHubStats.ps1
- Windows Network/Firewall Diagnostic Tools
- expert.md
- tutor.md
- cache-clean.sh
- cecho
- hermes-update-daily.sh
- devops.md
- .NET Backend Expert Agent (opencode)
- opencode.json
- start-opencode-server.sh
- Run-CacheClean.ps1
- unattended_setup.sh
- ai-config.bash
- hermes-update-notify.sh
- gbs Oh My Posh theme
- update.sh
- Homebrew Fallback Package Manager
- dev.md
- Tabby terminal config
- zsh_plugins.txt — External ZSH Plugin Manifest
- k8s-repo-install.sh
- cli.json
- kitty-install.sh
- microsoft-repo-install.sh
- _helpers.sh
- pi-install.sh
- ai-tools-update.sh
- herdr-setup.sh
- init-agents.md
- jetbrains-toolbox-install.sh
- git-install.sh
- Run-AIToolsUpdate.ps1
- github-cli-install.sh
- document-code.md
- .NET backend expert
- properties
- slack
- tts
- nodejs-install.sh
- tts
- agent
- agent
- tabby/config.yaml
- properties
- palette
- hermes/config.yaml
- foca/config.yaml
- terminal
- terminal
- discord
- discord
- browser
- browser
- delegation
- delegation
- palette
- dashboard
- security
- dashboard
- security
- curator
- guardrail
- tool_loop_guardrails
- kanban
- curator
- guardrail
- tool_loop_guardrails
- kanban
- gbs.omp.yaml
- tool_output
- checkpoints
- compression
- memory
- checkpoints
- compression
- memory
- skills
- skills
- segments
- approval
- vision
- voice
- approval
- vision
- voice
- approvals
- compression
- curator
- kanban_decomposer
- mcp
- monitor
- profile_describer
- skills_hub
- title_generation
- triage_specifier
- tts_audio_tags
- auxiliary
- approvals
- compression
- curator
- kanban_decomposer
- mcp
- monitor
- profile_describer
- skills_hub
- title_generation
- triage_specifier
- tts_audio_tags
- auxiliary
- tool_search
- telegram
- fallback_providers
- model
- web
- telegram
- fallback_providers
- model
- web
- code_execution
- human_delay
- matrix
- mattermost
- moca-graphify-platform/SKILL.md
- Read-only code review
- tool_search
- code_execution
- matrix
- mattermost
- human_delay
- slack
- tool_output
- Memory safety model (preview)
- mapped_shell_names
- gbs-text.omp.yaml
- Union types
- C# 15
- Memory safety model (preview)
- Union types
- C# 15
- Memory safety model (preview)
- Union types
- C# 15
- microsoft-repo-install.sh
- Collection expression arguments: `with(...)`
- Collection expression arguments: `with(...)`
- Collection expression arguments: `with(...)`
- Closed hierarchies: `closed`
- Closed hierarchies: `closed`
- Closed hierarchies: `closed`
- Extension indexers
- Extension indexers
- Extension indexers
- Labeled `break` and `continue`
- Labeled `break` and `continue`
- Labeled `break` and `continue`
- Guided learning tutor
- moca-setup-testing/SKILL.md
- settings.json
- moca/skills/csharp-15/references/breaking-changes.md
- moca/skills/csharp-15/references/interfaces-and-runtimes.md
- opencode/skills/csharp-15/references/breaking-changes.md
- opencode/skills/csharp-15/references/interfaces-and-runtimes.md
- pi/skills/csharp-15/references/breaking-changes.md
- pi/skills/csharp-15/references/interfaces-and-runtimes.md
- DevOps and infrastructure expert
- segments
- Get-GitHubStats.ps1 (GitHub Org Stats)
- openrouter
- Global Antigravity Instructions
- statusLine
- statusline.sh
- mapped_shell_names
- starship-install.sh
- antigravity-cli-setup.sh
- fastfetch-install.sh
- moca-stub-sandbox/SKILL.md
- moca-update-check/SKILL.md
- openrouter
- moca-starship-check/SKILL.md

## God Nodes (most connected - your core abstractions)
1. `hotkeys` - 100 edges
2. `cecho()` - 86 edges
3. `properties` - 44 edges
4. `display` - 40 edges
5. `display` - 40 edges
6. `properties` - 34 edges
7. `install_package()` - 31 edges
8. `terminal` - 25 edges
9. `terminal` - 25 edges
10. `decho()` - 22 edges

## Surprising Connections (you probably didn't know these)
- `dotnet-unit-testing Skill (opencode)` --semantically_similar_to--> `dotnet-unit-testing Skill (pi)`  [INFERRED] [semantically similar]
  opencode/skills/dotnet-unit-testing/SKILL.md → pi/skills/dotnet-unit-testing/SKILL.md
- `Zed config documentation` --references--> `Zed settings.json (stowed)`  [INFERRED]
  docs/zed.md → .zed/settings.json
- `Global Claude Code Instructions (LSP-first navigation, playwright-cli)` --semantically_similar_to--> `AGENTS.md (project agent guidelines)`  [INFERRED] [semantically similar]
  claude-code/user-config/CLAUDE.md → AGENTS.md
- `Rename-Files.ps1 (Bulk Rename with Dry-Run)` --semantically_similar_to--> `Dry-Run Safety Pattern`  [INFERRED] [semantically similar]
  win-tools/.tools/Rename-Files.ps1 → _scripts/core/_helpers.sh
- `Dotfiles README` --references--> `Headroom documentation`  [INFERRED]
  README.md → docs/headroom.md

## Import Cycles
- 2-file cycle: `_scripts/core/_helpers.sh -> _scripts/core/graphify-install.sh -> _scripts/core/_helpers.sh`
- 2-file cycle: `_scripts/core/_helpers.sh -> _scripts/core/rtk-setup.sh -> _scripts/core/_helpers.sh`
- 3-file cycle: `_scripts/core/_helpers.sh -> _scripts/core/graphify-install.sh -> _scripts/core/uv-install.sh -> _scripts/core/_helpers.sh`
- 3-file cycle: `_scripts/core/_helpers.sh -> _scripts/core/rtk-setup.sh -> _scripts/core/rtk-install.sh -> _scripts/core/_helpers.sh`
- 4-file cycle: `_scripts/core/_helpers.sh -> _scripts/core/rtk-setup.sh -> _scripts/core/rtk-install.sh -> _scripts/core/homebrew-install.sh -> _scripts/core/_helpers.sh`

## Hyperedges (group relationships)
- **Multi-distro GNU Stow deployment flow** — readme_gnu_stow, readme_package_tiers, agents, _opencode_agents_dotfiles_scripting_conventions [EXTRACTED 0.90]
- **Hermes multi-agent persona and agent-to-agent messaging protocol** — hermes__hermes_soul, hermes__hermes_profiles_foca_soul, hermes_config, hermes__hermes_profiles_foca_config [EXTRACTED 0.95]
- **Entry Points Using Shared Core** — dotfiles_setup, dotfiles_unattended_setup, dotfiles_update, scripts_core_helpers, scripts_core_options [EXTRACTED 1.00]
- **_helpers.sh as Universal Hub** — scripts_core_helpers, scripts_core_options, scripts_core_zed_setup, scripts_core_ghostty_setup, scripts_core_tmux_setup, scripts_core_claude_code_setup [EXTRACTED 1.00]
- **Terminal Emulator Tools** — scripts_core_kitty_install, scripts_core_tabby_install, scripts_core_zed_install [INFERRED 0.65]
- **Tools Using Homebrew as Fallback** — scripts_core_starship_install, scripts_core_nvim_install, scripts_core_onefetch_install, scripts_core_yazi_install, scripts_core_homebrew_install [INFERRED 0.75]
- **AI Coding Tools** — scripts_core_claude_code_install, scripts_core_claude_code_setup, scripts_core_opencode_install, scripts_core_opencode_setup [INFERRED 0.85]
- **Setup-Wraps-Install Pattern** — scripts_core_fastfetch_setup, scripts_core_fastfetch_install, scripts_core_git_setup, scripts_core_git_install, scripts_core_jetbrains_toolbox_setup, scripts_core_jetbrains_toolbox_install [INFERRED 0.85]
- **Shell Prompt Tools with Nerd Fonts** — scripts_core_starship_install, scripts_core_oh_my_posh_install, scripts_core_nerd_fonts_install [INFERRED 0.85]
- **Cross-Platform Claude Code Session Browsers** — tools_tools_cc_sessions, win_tools_get_cc_sessions [INFERRED 0.95]
- **Kubernetes Toolchain** — scripts_core_k8s_repo_install, scripts_core_kubectl_install, scripts_core_helm_install [INFERRED 0.95]
- **Claude Code Statusline Variants** — claude_code_user_config_statusline_command, claude_code_user_config_statusline_command_win, claude_code_user_config_statusline_slim [INFERRED 0.95]
- **Windows Network & Firewall Tools** — win_tools_tools_add_winfirewallrule, win_tools_tools_get_winfirewallrulebyport, win_tools_run_port_listen, win_tools_run_port_probe [INFERRED 0.95]

## Communities (223 total, 52 thin omitted)

### Community 0 - "git-authors-cleanup.sh"
Cohesion: 0.12
Nodes (44): AGENT_AUTHORS, AGENT_COAUTHORS, AGENT_COMMITTERS, backup_repo(), build_rewrite_inputs(), capture_remotes(), cecho(), current_branch_ref() (+36 more)

### Community 1 - "homebrew-install.sh"
Cohesion: 0.08
Nodes (17): base-tools-install.sh script, github-cli-install.sh script, glow-install.sh script, increase_ulimit(), install_package(), HOMEBREW_NO_ASK, homebrew-install.sh script, lsp-servers-install.sh script (+9 more)

### Community 2 - "Dotfiles README"
Cohesion: 0.09
Nodes (20): Dotfiles Agent (OpenCode subagent definition), Graphify knowledge-graph tool, Zed settings.json (stowed), AGENTS.md (project agent guidelines), Global Claude Code Instructions (LSP-first navigation, playwright-cli), Headroom documentation, Headroom (LLM context compression proxy), Hermes Agent documentation (+12 more)

### Community 3 - "wsl-setup-fedora-dev.sh"
Cohesion: 0.33
Nodes (8): WSL2 Environment Support, DOTFILES_PACKAGES, echo_error(), echo_warning(), wsl-setup-fedora-dev.sh script, stage_status(), usage(), _vscode_candidates

### Community 4 - "statusline-command.sh"
Cohesion: 0.17
Nodes (17): settings-part.json (Claude Code Settings), fmt_ctx_size(), fmt_pct(), fmt_reset_time(), get_mtime(), pct_color(), statusline-command.sh script, cents_to_dollars() (+9 more)

### Community 5 - "_options.sh"
Cohesion: 0.11
Nodes (18): Task Tier Hierarchy (Minimal/Console/Desktop), setup.sh (Interactive Setup), unattended_setup.sh (Unattended Setup), update.sh (System Update), ALL_CONSOLE_TASKS, ALL_DESKTOP_TASKS, ALL_TASKS, CONSOLE_EXTRA_TASKS (+10 more)

### Community 6 - "merge-opencode-config.py"
Cohesion: 0.13
Nodes (13): _key(), main(), merge(), strip_jsonc(), _key(), main(), merge(), strip_jsonc() (+5 more)

### Community 7 - "pi-lens-config.json"
Cohesion: 0.11
Nodes (17): autofix, enabled, contextInjection, enabled, format, enabled, mode, ignore (+9 more)

### Community 8 - "AGENTS.md — Operational Rules for AI Agents"
Cohesion: 0.18
Nodes (9): 1. Git Commit Policy — ALWAYS FOLLOW, 2. Verification Before Done, 3. Analysis/Plan Phase, 4. Lazy-Loading Sub-Rules, 5. General Conduct, 6. Code Intelligence and Navigation, 7. Browser Automation, AGENTS.md — Operational Rules for AI Agents (+1 more)

### Community 9 - "bash"
Cohesion: 0.11
Nodes (17): git commit *, git push *, rm *, sudo *, /tmp/*, *auth.json, *.env, *.env.example (+9 more)

### Community 10 - "claude-code-setup.sh"
Cohesion: 0.18
Nodes (8): AI Coding Tools (claude-code + opencode), Claude Code Plugin Marketplace, claude-code-install.sh script, CLAUDECODE_MARKETPLACES, CLAUDECODE_PLUGINS, opencode-install.sh script, playwright-install.sh script, Run-LocalWinEnvSetup.ps1 (Windows Dev Setup)

### Community 11 - "AdeoTEK Scripting Best Practices (Strictly Enforced)"
Cohesion: 0.18
Nodes (10): 1. Robust Conditional Logic, 2. Error Handling & Indentation, 3. Function & Variable Scoping, 4. Output & Logging Helpers, 5. Side-Effect Guarding (Dry Runs), 6. Script Setup Pattern, AdeoTEK Scripting Best Practices (Strictly Enforced), Core Responsibilities (+2 more)

### Community 12 - "config.bash"
Cohesion: 0.24
Nodes (7): config.bash script, COLORTERM, EDITOR, LC_ALL, path_append(), path_prepend(), Shell PATH Setup (Homebrew/Rust/Go/dotnet)

### Community 13 - "kitty-install.sh"
Cohesion: 0.24
Nodes (6): Install-Then-Setup Pattern, Terminal Emulator, kitty-install.sh script, kitty-setup.sh script, tabby-install.sh script, tabby-setup.sh script

### Community 15 - "cc-sessions.sh"
Cohesion: 0.29
Nodes (7): Claude Code Session Browser (cross-platform), ordered_projects, rm_files, rm_labels, seen_projects, cc-sessions.sh script, Get-ClaudeCodeSessions.ps1 (Win Session Browser)

### Community 17 - "uv-install.sh"
Cohesion: 0.02
Nodes (100): hotkeys, clear, close-pane, close-tab, combine-tabs, command-selector, copy, copy-current-path (+92 more)

### Community 18 - "install_package"
Cohesion: 0.08
Nodes (19): aws-cli-install.sh script, gcp-cli-install.sh script, ghostty-install.sh script, ghostty-setup.sh script, decho(), execute_command(), rename_dir_if_exists(), rename_file_if_exists() (+11 more)

### Community 19 - "dotnet-unit-testing Skill (opencode)"
Cohesion: 0.70
Nodes (5): .NET Unit Test Expert Agent (opencode), dotnet-unit-testing Skill (opencode), Arrange-Act-Assert (AAA) Test Pattern, NSubstitute Interface Mocking (Substitute.For, Arg matchers), dotnet-unit-testing Skill (pi)

### Community 20 - "Run-LocalWinEnvSetup.ps1"
Cohesion: 0.60
Nodes (4): CreateAlias(), ExitWithMessage(), ReadConfigFile(), Write-Color()

### Community 21 - "headroom-uninstall.sh"
Cohesion: 0.60
Nodes (5): confirm_or_exit(), remove_path(), headroom-uninstall.sh script, systemd_user_available(), usage()

### Community 22 - "setup.sh"
Cohesion: 0.60
Nodes (5): _render_grid(), _render_menu(), select_packages_grid(), setup.sh script, show_usage()

### Community 24 - "Windows Network/Firewall Diagnostic Tools"
Cohesion: 0.60
Nodes (3): Windows Network/Firewall Diagnostic Tools, Run-PortListen.ps1 (TCP/UDP Listener), Run-PortProbe.ps1 (TCP Connectivity Test)

### Community 26 - "tutor.md"
Cohesion: 0.50
Nodes (3): Core Principles, Response Style, When to Make Changes

### Community 27 - "cache-clean.sh"
Cohesion: 0.23
Nodes (39): cecho(), dir_size_kb(), fmt_kb(), have(), human_lines_to_kb(), in_use(), measure(), path_in_use() (+31 more)

### Community 28 - "cecho"
Cohesion: 0.14
Nodes (29): ansible-install.sh script, antigravity-cli-setup.sh script, claude-code-setup.sh script, docker-install.sh script, headroom-setup.sh script, cecho(), copy_files_if_missing(), enable_lingering() (+21 more)

### Community 34 - "opencode.json"
Cohesion: 0.20
Nodes (9): AGENTS.md — working rules, Approval required, Before changing code, Commit and PR titles, Git, Project context and skills, Scope, Tools (+1 more)

### Community 35 - "start-opencode-server.sh"
Cohesion: 0.33
Nodes (6): CORS, FORWARD, OPT_CORS, serve_args, start-opencode-server.sh script, usage()

### Community 36 - "Run-CacheClean.ps1"
Cohesion: 0.24
Nodes (29): Format-KB(), Get-SizeKB(), Invoke-StepResult(), Invoke-ToolClean(), Measure-Paths(), Remove-CachePath(), Remove-OldEntries(), Remove-VsCodeServerStale() (+21 more)

### Community 62 - "k8s-repo-install.sh"
Cohesion: 0.33
Nodes (4): Kubernetes Toolchain (kubectl + helm + k8s-repo), helm-install.sh script, k8s-repo-install.sh script, kubectl-install.sh script

### Community 63 - "cli.json"
Cohesion: 0.17
Nodes (11): animations, diffs, wrap, $schema, session, scrollbar, sidebar, thinking (+3 more)

### Community 64 - "kitty-install.sh"
Cohesion: 0.20
Nodes (9): Default configuration, Install, moca (MO Coding Agent) — dotfiles setup, Ollama (local or LAN), Paseo (ACP), Providers and credentials, Slash commands (prompt templates), Update (+1 more)

### Community 65 - "microsoft-repo-install.sh"
Cohesion: 0.40
Nodes (4): 📝 Code Template, 🛠 Core Methodology, .NET Unit Test Expert Skill, 📂 Project Integration

### Community 66 - "_helpers.sh"
Cohesion: 0.07
Nodes (21): Dry-Run Safety Pattern, Dry-Run Pattern in PowerShell Tools, Multi-Distro Support (Arch/Debian/Fedora), OS-Dispatch Pattern (case $CURRENT_OS_ID), stow_package() Helper Function, ansible-cleanup.sh script, git-install.sh script, git-setup.sh script (+13 more)

### Community 67 - "pi-install.sh"
Cohesion: 0.04
Nodes (48): streaming, display, background_process_notifications, bell_on_complete, busy_input_mode, cleanup_progress, compact, copy_shortcut (+40 more)

### Community 68 - "ai-tools-update.sh"
Cohesion: 0.67
Nodes (5): has(), has_antigravity(), run(), section(), ai-tools-update.sh script

### Community 69 - "herdr-setup.sh"
Cohesion: 0.50
Nodes (3): herdr-install.sh script, setup_herdr_completions(), herdr-setup.sh script

### Community 70 - "init-agents.md"
Cohesion: 0.50
Nodes (3): Pitfalls, Procedure, Verification (do before reporting done)

### Community 71 - "jetbrains-toolbox-install.sh"
Cohesion: 0.50
Nodes (3): Gather the change, Report, What to look for, in this order

### Community 72 - "git-install.sh"
Cohesion: 0.04
Nodes (48): streaming, display, background_process_notifications, bell_on_complete, busy_input_mode, cleanup_progress, compact, copy_shortcut (+40 more)

### Community 73 - "Run-AIToolsUpdate.ps1"
Cohesion: 0.31
Nodes (7): Get-LatestRtkRelease(), Get-RtkExePath(), Get-RtkVersion(), Has(), HasAntigravity(), Invoke-RtkFromSourceUpdate(), Test-RtkRunning()

### Community 74 - "github-cli-install.sh"
Cohesion: 0.50
Nodes (3): Fix and verify, Locate the cause, Reproduce first

### Community 75 - "document-code.md"
Cohesion: 0.50
Nodes (3): Recon, Verify before reporting done, Write

### Community 77 - ".NET backend expert"
Cohesion: 0.12
Nodes (16): ALWAYS, API endpoint pattern, Authentication flow, Code quality standards, Core responsibilities, Decision framework, Entity Framework Core, Escalation (+8 more)

### Community 78 - "properties"
Cohesion: 0.05
Nodes (43): alpine, always_enabled, arch, branch_ahead_icon, branch_behind_icon, branch_gone_icon, branch_icon, branch_identical_icon (+35 more)

### Community 79 - "slack"
Cohesion: 0.50
Nodes (4): slack, allowed_channels, free_response_channels, require_mention

### Community 80 - "tts"
Cohesion: 0.05
Nodes (43): voice, diarize, language_code, model_id, tag_audio_events, voice_id, audio_tags, model (+35 more)

### Community 81 - "nodejs-install.sh"
Cohesion: 0.43
Nodes (6): get_nodejs_version(), nodejs_version_matches(), nodejs_versions_match(), nodejs-install.sh script, pi_node_ok(), pi-install.sh script

### Community 82 - "tts"
Cohesion: 0.05
Nodes (43): voice, diarize, language_code, model_id, tag_audio_events, voice_id, audio_tags, model (+35 more)

### Community 83 - "agent"
Cohesion: 0.05
Nodes (41): agent, api_max_retries, clarify_timeout, coding_context, disabled_toolsets, environment_hint, environment_probe, gateway_auto_continue_freshness (+33 more)

### Community 84 - "agent"
Cohesion: 0.05
Nodes (41): agent, api_max_retries, clarify_timeout, coding_context, disabled_toolsets, environment_hint, environment_probe, gateway_auto_continue_freshness (+33 more)

### Community 85 - "tabby/config.yaml"
Cohesion: 0.06
Nodes (33): accessibility, appearance, opacity, clickableLinks, background, colors, cursor, foreground (+25 more)

### Community 86 - "properties"
Cohesion: 0.06
Nodes (33): alpine, always_enabled, arch, branch_max_length, cache_duration, debian, display_mode, elementary (+25 more)

### Community 87 - "palette"
Cohesion: 0.14
Nodes (14): palette, bg, blue, dfg, fg, green, lavender, orange (+6 more)

### Community 88 - "hermes/config.yaml"
Cohesion: 0.09
Nodes (22): Foca profile Hermes config (config.yaml), Foca persona SOUL.md (foca profile), Mo persona SOUL.md (Hermes default profile), command_allowlist, context, engine, cron, wrap_response (+14 more)

### Community 89 - "foca/config.yaml"
Cohesion: 0.09
Nodes (21): command_allowlist, context, engine, cron, wrap_response, file_read_max_chars, goals, max_turns (+13 more)

### Community 90 - "terminal"
Cohesion: 0.08
Nodes (25): terminal, auto_source_bashrc, backend, container_cpu, container_disk, container_memory, container_persistent, cwd (+17 more)

### Community 91 - "terminal"
Cohesion: 0.08
Nodes (25): terminal, auto_source_bashrc, backend, container_cpu, container_disk, container_memory, container_persistent, cwd (+17 more)

### Community 92 - "discord"
Cohesion: 0.09
Nodes (22): discord, allow_any_attachment, allowed_channels, auto_thread, dm_role_auth_guild, free_response_channels, history_backfill, history_backfill_limit (+14 more)

### Community 93 - "discord"
Cohesion: 0.09
Nodes (22): discord, allow_any_attachment, allowed_channels, auto_thread, dm_role_auth_guild, free_response_channels, history_backfill, history_backfill_limit (+14 more)

### Community 94 - "browser"
Cohesion: 0.11
Nodes (19): browser, allow_private_urls, auto_local_for_private_urls, camofox, cdp_url, cloud_provider, command_timeout, dialog_policy (+11 more)

### Community 95 - "browser"
Cohesion: 0.11
Nodes (19): browser, allow_private_urls, auto_local_for_private_urls, camofox, cdp_url, cloud_provider, command_timeout, dialog_policy (+11 more)

### Community 96 - "delegation"
Cohesion: 0.14
Nodes (14): delegation, api_key, api_mode, base_url, child_timeout_seconds, inherit_mcp_toolsets, max_concurrent_children, max_iterations (+6 more)

### Community 97 - "delegation"
Cohesion: 0.14
Nodes (14): delegation, api_key, api_mode, base_url, child_timeout_seconds, inherit_mcp_toolsets, max_concurrent_children, max_iterations (+6 more)

### Community 98 - "palette"
Cohesion: 0.14
Nodes (14): palette, bg, blue, dfg, fg, green, lavender, orange (+6 more)

### Community 99 - "dashboard"
Cohesion: 0.15
Nodes (13): password, password_hash, secret, session_ttl_seconds, username, dashboard, basic_auth, oauth (+5 more)

### Community 100 - "security"
Cohesion: 0.15
Nodes (13): security, acked_advisories, allow_lazy_installs, allow_private_urls, redact_secrets, tirith_enabled, tirith_fail_open, tirith_path (+5 more)

### Community 101 - "dashboard"
Cohesion: 0.15
Nodes (13): password, password_hash, secret, session_ttl_seconds, username, dashboard, basic_auth, oauth (+5 more)

### Community 102 - "security"
Cohesion: 0.15
Nodes (13): security, acked_advisories, allow_lazy_installs, allow_private_urls, redact_secrets, tirith_enabled, tirith_fail_open, tirith_path (+5 more)

### Community 103 - "curator"
Cohesion: 0.18
Nodes (11): enabled, keep, curator, archive_after_days, backup, consolidate, enabled, interval_hours (+3 more)

### Community 104 - "guardrail"
Cohesion: 0.18
Nodes (11): bedrock, discovery, guardrail, region, enabled, provider_filter, refresh_interval, guardrail_identifier (+3 more)

### Community 105 - "tool_loop_guardrails"
Cohesion: 0.18
Nodes (11): exact_failure, idempotent_no_progress, same_tool_failure, tool_loop_guardrails, hard_stop_after, hard_stop_enabled, warn_after, warnings_enabled (+3 more)

### Community 106 - "kanban"
Cohesion: 0.18
Nodes (11): kanban, auto_decompose, auto_decompose_per_tick, default_assignee, dispatch_in_gateway, dispatch_interval_seconds, dispatch_stale_timeout_seconds, failure_limit (+3 more)

### Community 107 - "curator"
Cohesion: 0.18
Nodes (11): enabled, keep, curator, archive_after_days, backup, consolidate, enabled, interval_hours (+3 more)

### Community 108 - "guardrail"
Cohesion: 0.18
Nodes (11): bedrock, discovery, guardrail, region, enabled, provider_filter, refresh_interval, guardrail_identifier (+3 more)

### Community 109 - "tool_loop_guardrails"
Cohesion: 0.18
Nodes (11): exact_failure, idempotent_no_progress, same_tool_failure, tool_loop_guardrails, hard_stop_after, hard_stop_enabled, warn_after, warnings_enabled (+3 more)

### Community 110 - "kanban"
Cohesion: 0.18
Nodes (11): kanban, auto_decompose, auto_decompose_per_tick, default_assignee, dispatch_in_gateway, dispatch_interval_seconds, dispatch_stale_timeout_seconds, failure_limit (+3 more)

### Community 111 - "gbs.omp.yaml"
Cohesion: 0.20
Nodes (9): blocks, alignment, newline, type, final_space, shell_integration, var, WinOS (+1 more)

### Community 112 - "tool_output"
Cohesion: 0.50
Nodes (4): tool_output, max_bytes, max_line_length, max_lines

### Community 113 - "checkpoints"
Cohesion: 0.22
Nodes (9): checkpoints, auto_prune, delete_orphans, enabled, max_file_size_mb, max_snapshots, max_total_size_mb, min_interval_hours (+1 more)

### Community 114 - "compression"
Cohesion: 0.22
Nodes (9): compression, abort_on_summary_failure, codex_gpt55_autoraise, enabled, hygiene_hard_message_limit, protect_first_n, protect_last_n, target_ratio (+1 more)

### Community 115 - "memory"
Cohesion: 0.22
Nodes (9): memory, flush_min_turns, memory_char_limit, memory_enabled, nudge_interval, provider, user_char_limit, user_profile_enabled (+1 more)

### Community 116 - "checkpoints"
Cohesion: 0.22
Nodes (9): checkpoints, auto_prune, delete_orphans, enabled, max_file_size_mb, max_snapshots, max_total_size_mb, min_interval_hours (+1 more)

### Community 117 - "compression"
Cohesion: 0.22
Nodes (9): compression, abort_on_summary_failure, codex_gpt55_autoraise, enabled, hygiene_hard_message_limit, protect_first_n, protect_last_n, target_ratio (+1 more)

### Community 118 - "memory"
Cohesion: 0.22
Nodes (9): memory, flush_min_turns, memory_char_limit, memory_enabled, nudge_interval, provider, user_char_limit, user_profile_enabled (+1 more)

### Community 119 - "skills"
Cohesion: 0.25
Nodes (8): skills, creation_nudge_interval, external_dirs, guard_agent_created, inline_shell, inline_shell_timeout, template_vars, write_approval

### Community 120 - "skills"
Cohesion: 0.25
Nodes (8): skills, creation_nudge_interval, external_dirs, guard_agent_created, inline_shell, inline_shell_timeout, template_vars, write_approval

### Community 121 - "segments"
Cohesion: 0.25
Nodes (8): segments, background, foreground, foreground_templates, style, template, trailing_diamond, type

### Community 122 - "approval"
Cohesion: 0.33
Nodes (6): api_key, base_url, model, provider, timeout, approval

### Community 123 - "vision"
Cohesion: 0.29
Nodes (7): vision, api_key, base_url, download_timeout, model, provider, timeout

### Community 124 - "voice"
Cohesion: 0.29
Nodes (7): voice, auto_tts, beep_enabled, max_recording_seconds, record_key, silence_duration, silence_threshold

### Community 125 - "approval"
Cohesion: 0.33
Nodes (6): api_key, base_url, model, provider, timeout, approval

### Community 126 - "vision"
Cohesion: 0.29
Nodes (7): vision, api_key, base_url, download_timeout, model, provider, timeout

### Community 127 - "voice"
Cohesion: 0.29
Nodes (7): voice, auto_tts, beep_enabled, max_recording_seconds, record_key, silence_duration, silence_threshold

### Community 128 - "approvals"
Cohesion: 0.33
Nodes (6): approvals, cron_mode, destructive_slash_confirm, mcp_reload_confirm, mode, timeout

### Community 129 - "compression"
Cohesion: 0.33
Nodes (6): compression, api_key, base_url, model, provider, timeout

### Community 130 - "curator"
Cohesion: 0.33
Nodes (6): curator, api_key, base_url, model, provider, timeout

### Community 131 - "kanban_decomposer"
Cohesion: 0.33
Nodes (6): kanban_decomposer, api_key, base_url, model, provider, timeout

### Community 132 - "mcp"
Cohesion: 0.33
Nodes (6): mcp, api_key, base_url, model, provider, timeout

### Community 133 - "monitor"
Cohesion: 0.33
Nodes (6): monitor, api_key, base_url, model, provider, timeout

### Community 134 - "profile_describer"
Cohesion: 0.33
Nodes (6): profile_describer, api_key, base_url, model, provider, timeout

### Community 135 - "skills_hub"
Cohesion: 0.33
Nodes (6): skills_hub, api_key, base_url, model, provider, timeout

### Community 136 - "title_generation"
Cohesion: 0.33
Nodes (6): title_generation, api_key, base_url, model, provider, timeout

### Community 137 - "triage_specifier"
Cohesion: 0.33
Nodes (6): triage_specifier, api_key, base_url, model, provider, timeout

### Community 138 - "tts_audio_tags"
Cohesion: 0.33
Nodes (6): tts_audio_tags, api_key, base_url, model, provider, timeout

### Community 139 - "auxiliary"
Cohesion: 0.29
Nodes (7): auxiliary, web_extract, api_key, base_url, model, provider, timeout

### Community 140 - "approvals"
Cohesion: 0.33
Nodes (6): approvals, cron_mode, destructive_slash_confirm, mcp_reload_confirm, mode, timeout

### Community 141 - "compression"
Cohesion: 0.33
Nodes (6): compression, api_key, base_url, model, provider, timeout

### Community 142 - "curator"
Cohesion: 0.33
Nodes (6): curator, api_key, base_url, model, provider, timeout

### Community 143 - "kanban_decomposer"
Cohesion: 0.33
Nodes (6): kanban_decomposer, api_key, base_url, model, provider, timeout

### Community 144 - "mcp"
Cohesion: 0.33
Nodes (6): mcp, api_key, base_url, model, provider, timeout

### Community 145 - "monitor"
Cohesion: 0.33
Nodes (6): monitor, api_key, base_url, model, provider, timeout

### Community 146 - "profile_describer"
Cohesion: 0.33
Nodes (6): profile_describer, api_key, base_url, model, provider, timeout

### Community 147 - "skills_hub"
Cohesion: 0.33
Nodes (6): skills_hub, api_key, base_url, model, provider, timeout

### Community 148 - "title_generation"
Cohesion: 0.33
Nodes (6): title_generation, api_key, base_url, model, provider, timeout

### Community 149 - "triage_specifier"
Cohesion: 0.33
Nodes (6): triage_specifier, api_key, base_url, model, provider, timeout

### Community 150 - "tts_audio_tags"
Cohesion: 0.33
Nodes (6): tts_audio_tags, api_key, base_url, model, provider, timeout

### Community 151 - "auxiliary"
Cohesion: 0.29
Nodes (7): auxiliary, web_extract, api_key, base_url, model, provider, timeout

### Community 152 - "tool_search"
Cohesion: 0.33
Nodes (6): enabled, max_search_limit, search_default_limit, threshold_pct, tools, tool_search

### Community 153 - "telegram"
Cohesion: 0.40
Nodes (5): rich_messages, telegram, allowed_chats, extra, reactions

### Community 154 - "fallback_providers"
Cohesion: 0.40
Nodes (5): fallback_providers, api_mode, base_url, model, provider

### Community 155 - "model"
Cohesion: 0.40
Nodes (5): model, api_mode, base_url, default, provider

### Community 156 - "web"
Cohesion: 0.40
Nodes (5): web, backend, extract_backend, search_backend, use_gateway

### Community 157 - "telegram"
Cohesion: 0.40
Nodes (5): rich_messages, telegram, allowed_chats, extra, reactions

### Community 158 - "fallback_providers"
Cohesion: 0.40
Nodes (5): fallback_providers, api_mode, base_url, model, provider

### Community 159 - "model"
Cohesion: 0.40
Nodes (5): model, api_mode, base_url, default, provider

### Community 160 - "web"
Cohesion: 0.40
Nodes (5): web, backend, extract_backend, search_backend, use_gateway

### Community 161 - "code_execution"
Cohesion: 0.50
Nodes (4): code_execution, max_tool_calls, mode, timeout

### Community 162 - "human_delay"
Cohesion: 0.50
Nodes (4): human_delay, max_ms, min_ms, mode

### Community 163 - "matrix"
Cohesion: 0.50
Nodes (4): matrix, allowed_rooms, free_response_rooms, require_mention

### Community 164 - "mattermost"
Cohesion: 0.50
Nodes (4): mattermost, allowed_channels, free_response_channels, require_mention

### Community 166 - "Read-only code review"
Cohesion: 0.33
Nodes (5): Procedure, Read-only code review, Rules, Verification, When to use

### Community 167 - "tool_search"
Cohesion: 0.50
Nodes (4): enabled, threshold_pct, tools, tool_search

### Community 168 - "code_execution"
Cohesion: 0.50
Nodes (4): code_execution, max_tool_calls, mode, timeout

### Community 169 - "matrix"
Cohesion: 0.50
Nodes (4): matrix, allowed_rooms, free_response_rooms, require_mention

### Community 170 - "mattermost"
Cohesion: 0.50
Nodes (4): mattermost, allowed_channels, free_response_channels, require_mention

### Community 171 - "human_delay"
Cohesion: 0.50
Nodes (4): human_delay, max_ms, min_ms, mode

### Community 172 - "slack"
Cohesion: 0.50
Nodes (4): slack, allowed_channels, free_response_channels, require_mention

### Community 173 - "tool_output"
Cohesion: 0.50
Nodes (4): tool_output, max_bytes, max_line_length, max_lines

### Community 174 - "Memory safety model (preview)"
Cohesion: 0.22
Nodes (8): Async and other details, Breaking changes when moving to the preview version, Enabling it (two independent switches), Memory safety model (preview), Requires-unsafe members (with the updated rules), The `safe` keyword, `unsafe(expression)`, What needs an `unsafe` context

### Community 177 - "gbs-text.omp.yaml"
Cohesion: 0.20
Nodes (9): blocks, alignment, newline, type, final_space, shell_integration, var, WinOS (+1 more)

### Community 178 - "Union types"
Cohesion: 0.22
Nodes (8): Conversions, Custom (hand-written) union types, Declaration syntax and rules, Exhaustiveness and null: the subtle part, Mistakes to avoid, Pattern matching: what each pattern tests, Union types, When to use a union

### Community 179 - "C# 15"
Cohesion: 0.22
Nodes (8): 0. Before using any C# 15 feature, C# 15, Diagnostic quick reference, Feature map, Non-negotiables when writing C# 15, Routing table, Sources, When to use this skill

### Community 180 - "Memory safety model (preview)"
Cohesion: 0.22
Nodes (8): Async and other details, Breaking changes when moving to the preview version, Enabling it (two independent switches), Memory safety model (preview), Requires-unsafe members (with the updated rules), The `safe` keyword, `unsafe(expression)`, What needs an `unsafe` context

### Community 181 - "Union types"
Cohesion: 0.22
Nodes (8): Conversions, Custom (hand-written) union types, Declaration syntax and rules, Exhaustiveness and null: the subtle part, Mistakes to avoid, Pattern matching: what each pattern tests, Union types, When to use a union

### Community 182 - "C# 15"
Cohesion: 0.22
Nodes (8): 0. Before using any C# 15 feature, C# 15, Diagnostic quick reference, Feature map, Non-negotiables when writing C# 15, Routing table, Sources, When to use this skill

### Community 183 - "Memory safety model (preview)"
Cohesion: 0.22
Nodes (8): Async and other details, Breaking changes when moving to the preview version, Enabling it (two independent switches), Memory safety model (preview), Requires-unsafe members (with the updated rules), The `safe` keyword, `unsafe(expression)`, What needs an `unsafe` context

### Community 184 - "Union types"
Cohesion: 0.22
Nodes (8): Conversions, Custom (hand-written) union types, Declaration syntax and rules, Exhaustiveness and null: the subtle part, Mistakes to avoid, Pattern matching: what each pattern tests, Union types, When to use a union

### Community 185 - "C# 15"
Cohesion: 0.22
Nodes (8): 0. Before using any C# 15 feature, C# 15, Diagnostic quick reference, Feature map, Non-negotiables when writing C# 15, Routing table, Sources, When to use this skill

### Community 186 - "microsoft-repo-install.sh"
Cohesion: 0.21
Nodes (10): dotnet_version_installed(), dotnet_version_matches(), get_dotnet_root(), get_dotnet_version(), install_dotnet_with_script(), dotnet-install.sh script, validate_dotnet_version(), microsoft-repo-install.sh script (+2 more)

### Community 187 - "Collection expression arguments: `with(...)`"
Cohesion: 0.25
Nodes (7): Builder types can take configuration parameters, Collection expression arguments: `with(...)`, Evaluation order, How `with(...)` binds, by target type, Mistakes to avoid, Overload resolution and inference ignore the arguments, Types that require constructor arguments now work

### Community 188 - "Collection expression arguments: `with(...)`"
Cohesion: 0.25
Nodes (7): Builder types can take configuration parameters, Collection expression arguments: `with(...)`, Evaluation order, How `with(...)` binds, by target type, Mistakes to avoid, Overload resolution and inference ignore the arguments, Types that require constructor arguments now work

### Community 189 - "Collection expression arguments: `with(...)`"
Cohesion: 0.25
Nodes (7): Builder types can take configuration parameters, Collection expression arguments: `with(...)`, Evaluation order, How `with(...)` binds, by target type, Mistakes to avoid, Overload resolution and inference ignore the arguments, Types that require constructor arguments now work

### Community 190 - "Closed hierarchies: `closed`"
Cohesion: 0.33
Nodes (5): Closed hierarchies: `closed`, Declaration rules, Exhaustiveness rules, Other effects, Union or closed hierarchy?

### Community 191 - "Closed hierarchies: `closed`"
Cohesion: 0.33
Nodes (5): Closed hierarchies: `closed`, Declaration rules, Exhaustiveness rules, Other effects, Union or closed hierarchy?

### Community 192 - "Closed hierarchies: `closed`"
Cohesion: 0.33
Nodes (5): Closed hierarchies: `closed`, Declaration rules, Exhaustiveness rules, Other effects, Union or closed hierarchy?

### Community 193 - "Extension indexers"
Cohesion: 0.40
Nodes (4): Extension indexers, Limitations, Rules, Unlock `^`, ranges and list patterns with extensions

### Community 194 - "Extension indexers"
Cohesion: 0.40
Nodes (4): Extension indexers, Limitations, Rules, Unlock `^`, ranges and list patterns with extensions

### Community 195 - "Extension indexers"
Cohesion: 0.40
Nodes (4): Extension indexers, Limitations, Rules, Unlock `^`, ranges and list patterns with extensions

### Community 196 - "Labeled `break` and `continue`"
Cohesion: 0.50
Nodes (3): Labeled `break` and `continue`, Refactoring guidance, Rules

### Community 197 - "Labeled `break` and `continue`"
Cohesion: 0.50
Nodes (3): Labeled `break` and `continue`, Refactoring guidance, Rules

### Community 198 - "Labeled `break` and `continue`"
Cohesion: 0.50
Nodes (3): Labeled `break` and `continue`, Refactoring guidance, Rules

### Community 199 - "Guided learning tutor"
Cohesion: 0.33
Nodes (5): Core principles, Guided learning tutor, Response style, When to make changes, When to use

### Community 201 - "settings.json"
Cohesion: 0.25
Nodes (7): defaultModel, defaultProvider, defaultTools, enableInstallTelemetry, packages, $schema, theme

### Community 208 - "DevOps and infrastructure expert"
Cohesion: 0.40
Nodes (4): DevOps and infrastructure expert, Verification, When to use, Working rules

### Community 209 - "segments"
Cohesion: 0.29
Nodes (7): segments, background, foreground, foreground_templates, style, template, type

### Community 211 - "openrouter"
Cohesion: 0.50
Nodes (4): openrouter, min_coding_score, response_cache, response_cache_ttl

### Community 212 - "Global Antigravity Instructions"
Cohesion: 0.33
Nodes (5): Browser Tasks, Codebase Navigation and Knowledge Graph, Global Antigravity Instructions, Safety and Secrets, Verification Before Done

### Community 213 - "statusLine"
Cohesion: 0.33
Nodes (5): $schema, statusLine, command, enabled, type

### Community 214 - "statusline.sh"
Cohesion: 0.83
Nodes (3): fmt_ctx_size(), pct_color(), statusline.sh script

### Community 216 - "starship-install.sh"
Cohesion: 0.17
Nodes (10): Shell Prompt Customization Tool, bash-setup.sh script, process_args(), _helpers.sh script, nerd-fonts-install.sh script, oh-my-posh-install.sh script, oh-my-posh-setup.sh script, starship-install.sh script (+2 more)

### Community 221 - "openrouter"
Cohesion: 0.50
Nodes (4): openrouter, min_coding_score, response_cache, response_cache_ttl

## Knowledge Gaps
- **62 isolated node(s):** `MINIMAL_TASKS`, `CONSOLE_ONLY_TASKS`, `CONSOLE_TASKS`, `CONSOLE_EXTRA_TASKS`, `ALL_CONSOLE_TASKS` (+57 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1460 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **52 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `auxiliary` connect `auxiliary` to `foca/config.yaml`, `approval`, `vision`, `compression`, `curator`, `kanban_decomposer`, `mcp`, `monitor`, `profile_describer`, `skills_hub`, `title_generation`, `triage_specifier`, `tts_audio_tags`?**
  _High betweenness centrality (0.019) - this node is a cross-community bridge._
- **What connects `MINIMAL_TASKS`, `CONSOLE_ONLY_TASKS`, `CONSOLE_TASKS` to the rest of the system?**
  _62 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `git-authors-cleanup.sh` be split into smaller, more focused modules?**
  _Cohesion score 0.1191919191919192 - nodes in this community are weakly interconnected._
- **Why does `display` connect `git-install.sh` to `foca/config.yaml`?**
  _High betweenness centrality (0.017) - this node is a cross-community bridge._
- **Should `homebrew-install.sh` be split into smaller, more focused modules?**
  _Cohesion score 0.08266129032258064 - nodes in this community are weakly interconnected._
- **Why does `agent` connect `agent` to `foca/config.yaml`?**
  _High betweenness centrality (0.016) - this node is a cross-community bridge._
- **Should `Dotfiles README` be split into smaller, more focused modules?**
  _Cohesion score 0.08923076923076922 - nodes in this community are weakly interconnected._