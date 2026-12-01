{ config, pkgs, ... }:

{
	programs.gamemode.enable = true;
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

	programs.steam =
	{
		enable = true;
		gamescopeSession.enable = true;
	};

	environment.systemPackages = with pkgs;
	[
		protonup-ng
		mangohud
	];
}
