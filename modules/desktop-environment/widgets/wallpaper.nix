{ config, pkgs, lxlib, ... }:
let
#robot-shepherd.png
	wallpaper = pkgs.writeShellScript "swaybg-script" ''
		${pkgs.killall}/bin/killall swaybg
		${pkgs.swaybg}/bin/swaybg --i "${lxlib.fromRoot /resources/wallpapers/gameboy-denoised-orange2.png }" --output "*" & disown
	'';
in
{
	wayland.windowManager.hyprland.settings.exec-once = [ "${wallpaper}" ];
	wayland.windowManager.hyprland.settings.bind = [ "$mod_Control, W, exec, ${wallpaper}" ];
}