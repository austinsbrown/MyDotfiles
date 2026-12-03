{
	description = "NixOS config for asb-nixos";

	inputs =
	{
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
	};

	outputs = { nixpkgs, ... }:
	{
		# The name matches networking.hostName, so `nixos-rebuild switch --flake .` picks it automatically.
		nixosConfigurations.asb-nixos = nixpkgs.lib.nixosSystem
		{
			system = "x86_64-linux";
			modules = [ ./configuration.nix ];
		};
	};
}
