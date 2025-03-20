{ config, pkgs, lxlib, ...}:
let
	restart = pkgs.writeShellScript "restart-ags" ''
		if [[ $(ags list) ]]; then ags quit; fi
		ags run --directory ${lxlib.fromRoot /config/ags/bar } & disown
	'';
in
{
	wayland.windowManager.hyprland.settings.bind = [ "$mod_Control, W, exec, ${restart}" ]; 
}