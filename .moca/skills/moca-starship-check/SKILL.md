---
name: moca-starship-check
description: MUST use when editing or verifying Starship custom segments in starship/.config/starship/*.toml.
auto: true
---

# Verifying Starship custom segments

- **When testing Starship segments**: in Nx/ng workspace (no `.git`): `STARSHIP_CONFIG=/home/georg/.dotfiles/starship/.config/starship/starship.toml STARSHIP_CACHE=/tmp/sc starship prompt`; dotfiles cwd shows neither (×1, 2026-12-22)
- **When checking a workspace prompt**: `cd /home/georg/projects/_testing/angular-demo && STARSHIP_CONFIG=/home/georg/.config/starship/starship.toml starship explain`; plain `prompt` hides why .NET fires from project.json (×1, 2026-12-22)
