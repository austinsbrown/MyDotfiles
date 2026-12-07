# MyDotfiles

My personal Linux configs, grouped by the environment they're for.

| Folder | What it is |
|--------|------------|
| [`NixOS/`](NixOS) | NixOS system config for my main machine: GNOME and KDE Plasma 6, Nvidia PRIME offload, Steam/gamemode and Podman |
| [`Common/`](Common) | Configs shared across setups: fish, kitty and wallpapers |
| [`Plasma-Everblush/`](Plasma-Everblush) | An Everblush theme set for KDE Plasma 6 |
| [`BSPWM/`](BSPWM) | Legacy Arch Linux setup with bspwm, sxhkd, polybar, rofi and picom |
| [`WSL/`](WSL) | zsh (oh-my-zsh) and alacritty configs for WSL |

## NixOS

`flake.nix` is the entry point. It pins nixpkgs (the exact commit is recorded in `flake.lock`), passes `username` to every module, and builds `hosts/asb-nixos/default.nix`. That host file picks the modules and holds everything specific to the machine: hostname, desktop choice, Nvidia PRIME bus IDs and `stateVersion`.

- `modules/core/`: boot, Nix settings (gc, flakes, nh), locale, PipeWire audio, and services like NetworkManager, printing, Bluetooth and Flatpak
- `modules/desktop/`: Plasma 6 and GNOME. Set `my.desktop = "plasma";` or `"gnome"` in the host file; only the selected one is enabled.
- `modules/hardware/nvidia-prime.nix`: Nvidia driver with PRIME offload. The bus IDs are set in the host file; check them for your hardware.
- `modules/gaming.nix`: Steam with a gamescope session, gamemode and MangoHud
- `modules/packages.nix`: system packages and fonts
- `modules/virtualisation.nix`: Podman
- `users/austinsbrown.nix`: the user account and fish shell

`hosts/asb-nixos/hardware-configuration.nix` is specific to my machine. On a different machine, replace it with the one NixOS generated in `/etc/nixos/`. Flakes only see files tracked by git, so `git add` any new files before rebuilding.

The first time, flakes aren't enabled yet, so turn them on for these two commands:

```bash
nix --extra-experimental-features 'nix-command flakes' flake lock ./NixOS   # creates flake.lock; commit it
sudo env NIX_CONFIG='experimental-features = nix-command flakes' nixos-rebuild switch --flake ./NixOS#asb-nixos
```

After that:

```bash
sudo nixos-rebuild switch --flake ./NixOS   # rebuild with the pinned nixpkgs
nix flake update --flake ./NixOS            # move nixpkgs to the latest commit, then commit flake.lock
```

## Common

- **fish** (`Common/fish/config.fish` → `~/.config/fish/`): sets up starship, eza aliases and a few git shortcuts.
- **kitty** (`Common/kitty/` → `~/.config/kitty/`): `kitty.conf` takes its colors from an included theme file. To switch themes, change `include everblush_theme.conf` to `catppuccin_mocha_theme.conf`.
- **Wallpapers** (`Common/Wallpapers/`): wallpaper collection.

## Plasma-Everblush

A Plasma 6 port of the Everblush XFCE rice. It includes a color scheme, a Plasma Style, an Aurorae window decoration, Konsole colors and an icon overlay on Tela.

```bash
Plasma-Everblush/install.sh           # install into ~/.local/share
Plasma-Everblush/install.sh --apply   # install and apply to the running session
```

See [`Plasma-Everblush/README.md`](Plasma-Everblush/README.md) for details and for how to regenerate the SVGs, and [`PALETTE.md`](Plasma-Everblush/PALETTE.md) for the colors.

## BSPWM (legacy)

`BSPWM/install.sh` installs packages with pacman/yay on Arch and copies the configs into `~/.config`. It hasn't been kept up to date since fish, kitty and the wallpapers moved to `Common/`, so check the paths before running it.
