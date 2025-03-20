{ config, pkgs, ...}:
{
	wayland.windowManager.hyprland.settings = {
		monitor = [
			",preferred, auto, 1"
			"eDP-2, 2560x1600@165, 0x0, 1.066667"
		];
	};
}
