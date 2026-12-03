# AGENTS.md

## Repository scope
- Personal dotfiles repo, not a buildable app/library. Main areas: `NixOS/`, `Common/`, `Plasma-Everblush/`, `BSPWM/` (legacy), `WSL/`.
- No CI, test suite, lint, or typecheck config found. Verify changes by reading affected files and running only commands relevant to the touched area.

## NixOS (`NixOS/`)
- Entry point: `flake.nix` defines `nixosConfigurations.asb-nixos` (`x86_64-linux`, nixpkgs `nixos-26.11`) and imports `configuration.nix`.
- `configuration.nix` composes modules: `hardware-configuration.nix`, `nvidia-hybrid.nix`, `plasma.nix`, `gaming.nix`. Only import one of `gnome.nix` or `plasma.nix` (each enables its own display manager). `flatpak.nix` exists but is not imported; flatpaks are enabled directly in `configuration.nix`.
- `hardware-configuration.nix` is machine-specific; on another machine replace with `/etc/nixos/hardware-configuration.nix`.
- Flakes only see git-tracked files: `git add` any new Nix files before rebuilding.
- Commands (from README; run from repo root unless noted):
  - First-time bootstrap: `nix --extra-experimental-features 'nix-command flakes' flake lock ./NixOS`
  - First-time switch: `sudo env NIX_CONFIG='experimental-features = nix-command flakes' nixos-rebuild switch --flake ./NixOS#asb-nixos`
  - Rebuild: `sudo nixos-rebuild switch --flake ./NixOS`
  - Update nixpkgs pin: `nix flake update --flake ./NixOS` then commit `flake.lock`
- Gotchas: `nvidia-hybrid.nix` contains unresolved merge-conflict markers; resolve before using it. Nvidia PRIME bus IDs are hardware-specific (`lspci -D | grep -E "VGA|3D"`, hex->decimal). `system.stateVersion` is intentionally pinned.

## Common (`Common/`)
- `fish/config.fish` -> `~/.config/fish/`; defines starship init and aliases (`ls/eza`, `ll`, `lt`, git shortcuts).
- `kitty/kitty.conf` -> `~/.config/kitty/`; theme is selected by `include everblush_theme.conf` (alternative: `catppuccin_mocha_theme.conf`).

## Plasma-Everblush (`Plasma-Everblush/`)
- Install: `Plasma-Everblush/install.sh` (copies into `~/.local/share`); `--apply` also applies via `plasma-apply-*`, `kwin-applywindowdecoration`, `plasma-changeicons`.
- Icon overlay `Everblush-glyphs` is generated from installed Tela at `~/.local/share/icons/Tela`, not shipped.
- Regenerate generated assets with scripts, not hand-edits: `plasma/generate-desktoptheme.py`, `plasma/check-ids.py`, `icons/generate-glyphs.py`, `aurorae/generate.py`. Keep Aurorae shadow sizes in step with `Everblushrc` padding.

## Legacy/other
- `BSPWM/install.sh` is an Arch-era installer; README notes it is stale since fish/kitty/wallpapers moved to `Common/` - verify paths before using.
- `WSL/` contains simple zsh/oh-my-zsh and alacritty configs; `.zshrc` includes machine-specific paths/aliases.
