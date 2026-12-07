{ config, username, ... }:

{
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
		flake = "${config.users.users.${username}.home}/Projects/MyDotfiles/NixOS";
	};

	nixpkgs.config.allowUnfree = true;
}
