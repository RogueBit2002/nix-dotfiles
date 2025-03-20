{ config, pkgs, ...}:

{
	wayland.windowManager.hyprland.settings.bind = ["$mod, R, exec, ${pkgs.killall}/bin/killall bemenu-run; bemenu-run"];
	home.packages = with pkgs; [ bemenu ];
}