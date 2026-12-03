# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
	imports =
	[ # Include the results of the hardware scan.
		./hardware-configuration.nix
		# Only import one of gnome.nix or plasma.nix; each enables its own display manager.
		./nvidia-hybrid.nix
		./plasma.nix
		./gaming.nix
	];

	# Bootloader.
	boot.loader.systemd-boot.enable = true;
	boot.loader.systemd-boot.configurationLimit = 10; # Keep /boot from filling up with old generations
	boot.loader.efi.canTouchEfiVariables = true;

	# Clean up old generations and deduplicate the Nix store.
	nix.gc =
	{
		automatic = true;
		dates = "weekly";
		options = "--delete-older-than 14d";
	};
	nix.settings.auto-optimise-store = true;

	# Needed to build this config from flake.nix.
	nix.settings.experimental-features = [ "nix-command" "flakes" ];

	# nh (yet another Nix CLI helper), e.g. `nh os switch` / `nh os boot`.
	# Sets NH_FLAKE so nh defaults to this repo's flake.
	# Don't enable programs.nh.clean: it conflicts with nix.gc.automatic above.
	programs.nh =
	{
		enable = true;
		flake = "${config.users.users.austinsbrown.home}/Projects/MyDotfiles/NixOS";
	};

	# Compressed swap in RAM.
	zramSwap.enable = true;

	networking.hostName = "asb-nixos"; # Define your hostname.
	# networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

	# Configure network proxy if necessary
	# networking.proxy.default = "http://user:password@proxy:port/";
	# networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

	# Enable networking
	networking.networkmanager.enable = true;

	# Set your time zone.
	time.timeZone = "America/Chicago";

	# Select internationalisation properties.
	i18n.defaultLocale = "en_US.UTF-8";

	# Enable the X11 windowing system.
	services.xserver.enable = true;

	# Enable Flatpaks
	services.flatpak.enable = true;

	# Configure keymap in X11
	services.xserver.xkb =
	{
		layout = "us";
		variant = "";
	};

	# Enable CUPS to print documents.
	services.printing.enable = true;

	# Firmware updates via `fwupdmgr`.
	services.fwupd.enable = true;

	# Enable sound with pipewire.
	services.pulseaudio.enable = false;
	security.rtkit.enable = true;
	services.pipewire =
	{
		enable = true;
		alsa.enable = true;
		alsa.support32Bit = true;
		pulse.enable = true;
		# If you want to use JACK applications, uncomment this
		#jack.enable = true;

		# use the example session manager (no others are packaged yet so this is enabled by default,
		# no need to redefine it in your config for now)
		#media-session.enable = true;
	};

	# Enable touchpad support (enabled default in most desktopManager).
	# services.xserver.libinput.enable = true;

	# Install fish
	programs.fish.enable = true;

	# Define a user account. Don't forget to set a password with ‘passwd’.
	users.users.austinsbrown =
	{
		isNormalUser = true;
		description = "austinsbrown";
		extraGroups = [ "networkmanager" "wheel" ];
		shell = pkgs.fish;
	};

	# Allow unfree packages
	nixpkgs.config.allowUnfree = true;

	# List packages installed in system profile. To search, run:
	# $ nix search wget
	environment.systemPackages = with pkgs;
	[
		discord
		eza
		firefox
		gdu
		git
		impression
		kitty
		lshw
		python3
		obsidian
		onlyoffice-desktopeditors
		opencode
		resources
		# spotify
		starship
		vim
		vlc
		vscode.fhs
		wget
		yazi
	];

	fonts.packages = with pkgs;
	[
		nerd-fonts.jetbrains-mono
	];

	hardware.bluetooth =
	{
		enable = true;          # Enables support for Bluetooth
		powerOnBoot = true;     # Powers up the default Bluetooth controller on boot
	};

	virtualisation.podman =
	{
		enable = true;
		dockerCompat = true;
		defaultNetwork.settings.dns_enabled = true; # Required for containers under podman-compose to be able to talk to each other.
	};

	# Enable the OpenSSH daemon.
	# services.openssh.enable = true;

	# This value determines the NixOS release from which the default
	# settings for stateful data, like file locations and database versions
	# on your system were taken. It‘s perfectly fine and recommended to leave
	# this value at the release version of the first install of this system.
	# Before changing this value read the documentation for this option
	# (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
	system.stateVersion = "25.11"; # Did you read the comment?
}
