{ pkgs, ... }:

{
	# To search, run: `nix search nixpkgs <name>`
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
		spotify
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
}
