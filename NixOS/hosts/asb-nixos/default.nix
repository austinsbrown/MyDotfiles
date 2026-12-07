{ ... }:

{
	imports =
	[
		./hardware-configuration.nix
		../../modules/core
		../../modules/desktop
		../../modules/hardware/nvidia-prime.nix
		../../modules/gaming.nix
		../../modules/packages.nix
		../../modules/virtualisation.nix
		../../users/austinsbrown.nix
	];

	networking.hostName = "asb-nixos";

	# "plasma" or "gnome".
	my.desktop = "plasma";

	# Find these with `lspci -D | grep -E "VGA|3D"`. lspci prints hexadecimal: convert each part to decimal,
	# remove the padding (leading zeroes) and replace the dot with a colon. e.g. 0000:65:00.0 -> "PCI:101:0:0"
	# Use intelBusId instead of amdgpuBusId on machines with an Intel iGPU.
	hardware.nvidia.prime =
	{
		nvidiaBusId = "PCI:1:0:0";
		amdgpuBusId = "PCI:101:0:0";
	};

	# The NixOS release this machine was first installed with. Leave it as is; don't bump it on upgrades.
	system.stateVersion = "25.11";
}
