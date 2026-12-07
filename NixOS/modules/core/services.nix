{ ... }:

{
	networking.networkmanager.enable = true;

	# X11 windowing system.
	services.xserver.enable = true;

	services.flatpak.enable = true;

	# CUPS printing.
	services.printing.enable = true;

	# Firmware updates via `fwupdmgr`.
	services.fwupd.enable = true;

	hardware.bluetooth =
	{
		enable = true;
		powerOnBoot = true; # Powers up the default Bluetooth controller on boot
	};
}
