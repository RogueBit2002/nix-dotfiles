{ config, pkgs, ...}:
{
	wayland.windowManager.hyprland.settings = {
		input = {
			kb_layout = "us";
			touchpad = {
				natural_scroll = true;
			};

			sensitivity = 0;
		};

		
	};
}