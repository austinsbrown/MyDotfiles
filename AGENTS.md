# AGENTS.md

## Repository scope
- Personal dotfiles repo, not a buildable app/library. Main areas: `NixOS/`, `Common/`, `Plasma-Everblush/`, `BSPWM/` (legacy), `WSL/`.
- No CI, test suite, lint, or typecheck config found. Verify changes by reading affected files and running only commands relevant to the touched area.

## NixOS (`NixOS/`)
- Entry point: `flake.nix` defines `nixosConfigurations.asb-nixos` (`x86_64-linux`, nixpkgs `nixos-26.11`), passes `specialArgs.username`, and imports `hosts/asb-nixos/default.nix`.
- Layout: `hosts/<host>/` holds the import list and machine-specific values (hostname, `my.desktop`, PRIME bus IDs, `stateVersion`) plus `hardware-configuration.nix`; `modules/core/` (boot, nix, locale, audio, services), `modules/desktop/`, `modules/hardware/nvidia-prime.nix`, `modules/gaming.nix`, `modules/packages.nix`, `modules/virtualisation.nix`; `users/<user>.nix`.
- Desktop is chosen by `my.desktop = "plasma" | "gnome"` (option in `modules/desktop/default.nix`); each desktop module is wrapped in `lib.mkIf`, so don't import `plasma.nix`/`gnome.nix` directly.
- Use `username` (module arg) instead of hardcoding `austinsbrown`.
- `hosts/asb-nixos/hardware-configuration.nix` is machine-specific; on another machine replace with `/etc/nixos/hardware-configuration.nix`.
- Flakes only see git-tracked files: `git add` any new Nix files before rebuilding.
- Commands (from README; run from repo root unless noted):
  - First-time bootstrap: `nix --extra-experimental-features 'nix-command flakes' flake lock ./NixOS`
  - First-time switch: `sudo env NIX_CONFIG='experimental-features = nix-command flakes' nixos-rebuild switch --flake ./NixOS#asb-nixos`
  - Rebuild: `sudo nixos-rebuild switch --flake ./NixOS`
  - Update nixpkgs pin: `nix flake update --flake ./NixOS` then commit `flake.lock`
- Gotchas: Nvidia PRIME bus IDs (in the host file) are hardware-specific (`lspci -D | grep -E "VGA|3D"`, hex->decimal). `system.stateVersion` is intentionally pinned.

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
