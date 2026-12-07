{ config, pkgs, ... }:

{
	# Zen kernel for lower desktop/input latency. The Nvidia driver follows config.boot.kernelPackages.
	boot.kernelPackages = pkgs.linuxPackages_zen;

	# NTSYNC: faster Windows sync primitives for Wine/Proton (kernel 6.14+).
	boot.kernelModules = [ "ntsync" ];

	# Automatic process prioritisation using the CachyOS rule set.
	services.ananicy =
	{
		enable = true;
		package = pkgs.ananicy-cpp;
		rulesProvider = pkgs.ananicy-rules-cachyos;
	};

	# Feral GameMode: while a game launched with `gamemoderun` is running, it switches the CPU
	# governor to performance, raises the game's priority, and reverts everything when the game exits.
	programs.gamemode =
	{
		enable = true;
		settings =
		{
			# How much to raise the game's CPU priority. Positive values are inverted,
			# so 10 means the game runs at nice -10 (higher priority than normal apps).
			general.renice = 10;

			# Commands run when GameMode turns on and off. Here they pop up a desktop
			# notification, which is an easy way to confirm GameMode is actually active.
			custom =
			{
				start = "${pkgs.libnotify}/bin/notify-send 'GameMode on'";
				end = "${pkgs.libnotify}/bin/notify-send 'GameMode off'";
			};
		};
	};

	# GameMode only allows members of this group to raise process priority; without it, the renice fails.
	users.users.austinsbrown.extraGroups = [ "gamemode" ];

	# Xbox wireless controller over Bluetooth (more reliable than the kernel xpad driver).
	hardware.xpadneo.enable = true;

	# Extra udev rules for common controllers (supplements Steam's rules).
	hardware.steam-hardware.enable = true;

	programs.gamescope =
	{
		enable = true;
		capSysNice = false; # true would give gamescope higher CPU scheduling priority, but breaks running it inside Steam

		# Enable gamescope's Vulkan WSI layer
		env =
		{
			ENABLE_GAMESCOPE_WSI = "1";
		};
	};

	# Games still render on the AMD iGPU unless launched through `nvidia-offload`. Typical Steam launch options:
	#   gamemoderun gamescope <flags> -- nvidia-offload %command%
	programs.steam =
	{
		# Installs Steam with the 32-bit libraries it needs, plus udev rules for Steam controllers and the Steam Deck.
		enable = true;

		# Adds a "Steam (gamescope)" session to the login screen that boots straight into
		# Big Picture mode inside gamescope, like a Steam Deck.
		gamescopeSession.enable = true;

		# Extra Proton builds that show up in a game's Properties > Compatibility menu.
		# Proton-GE carries game fixes and media codecs that Valve's Proton doesn't, and updates with the system.
		extraCompatPackages = [ pkgs.proton-ge-bin ];

		# Winetricks for Proton: installs Windows components (e.g. Visual C++ runtimes, .NET) into a single game's prefix.
		protontricks.enable = true;

		# Opens the ports Steam Remote Play uses, so you can stream games to or from other devices on your network.
		remotePlay.openFirewall = true;

		# Opens the ports that let Steam copy installed games from another PC on your network instead of downloading them.
		localNetworkGameTransfers.openFirewall = true;
	};

	environment.systemPackages = with pkgs;
	[
		mangohud
	];
}
