{ config, ...}:
{
	programs.kitty.enable = true;
	wayland.windowManager.hyprland.settings.bind = [ "$mod, Return, exec, kitty" ];
}