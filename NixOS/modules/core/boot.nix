{ ... }:

{
	boot.loader.systemd-boot.enable = true;
	boot.loader.systemd-boot.configurationLimit = 10; # Keep /boot from filling up with old generations
	boot.loader.efi.canTouchEfiVariables = true;

	# Compressed swap in RAM.
	zramSwap.enable = true;
}
