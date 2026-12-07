{ config, lib, pkgs, ... }:

lib.mkIf (config.my.desktop == "plasma")
{
	services =
	{
		desktopManager.plasma6.enable = true;
		displayManager.plasma-login-manager.enable = true;
	};

	programs.partition-manager.enable = true;

	environment.systemPackages = with pkgs;
	[
		konsave
	];

	# Don't install KMail/Kontact/Akonadi and the rest of KDE PIM.
	programs.kde-pim.enable = false;

	environment.plasma6.excludePackages = with pkgs.kdePackages;
	[
		discover
		kate
		konsole
		plasma-systemmonitor
	];
}
