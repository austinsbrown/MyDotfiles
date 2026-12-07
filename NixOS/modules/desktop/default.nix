{ lib, ... }:

{
	imports =
	[
		./gnome.nix
		./plasma.nix
	];

	# Each desktop enables its own display manager, so only one can be active.
	options.my.desktop = lib.mkOption
	{
		type = lib.types.enum [ "plasma" "gnome" ];
		description = "Which desktop environment to enable.";
	};
}
