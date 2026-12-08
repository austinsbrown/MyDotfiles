{ ... }:

{
	boot.loader.systemd-boot.enable = true;
	boot.loader.systemd-boot.configurationLimit = 10; # Keep /boot from filling up with old generations
	boot.loader.efi.canTouchEfiVariables = true;

	# Compressed swap in RAM.
	zramSwap.enable = true;

	# Swapping to zram is cheap (no disk I/O), so let the kernel use it more eagerly than the default of 60.
	boot.kernel.sysctl."vm.swappiness" = 180;
}
