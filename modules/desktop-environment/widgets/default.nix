{ config, pkgs, flakeInputs, lxlib, ...}:
{
	
	imports = [ 
		flakeInputs.ags.homeManagerModules.default
		./bar.nix
		./launcher.nix
		./wallpaper.nix
	];

    programs.ags = {
		enable = true;

		# symlink to ~/.config/ags
		configDir = lxlib.fromRoot /config/ags;

		# additional packages to add to gjs's runtime
		extraPackages = with pkgs; [
			flakeInputs.ags.packages.${pkgs.system}.battery
			flakeInputs.ags.packages.${pkgs.system}.hyprland
			#fzf
		];
	};

	#wayland.windowManager.hyprland.settings.bind = [ "$mod_Control_Shift, W, exec, ${restart}" ]; 
}