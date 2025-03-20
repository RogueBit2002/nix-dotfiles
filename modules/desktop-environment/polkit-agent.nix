{ config, pkgs, ... }:

{
	systemd.user.services.hyprland-polkit-agent = {
		Unit = {
			Description = "Polkit agent, defined outside of hyprland";
			Wants = [ "graphical-session.target" ];
			After = [ "graphical-session.target" ];
		};
		
		Service = {
			Type = "simple";
			ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
			Restart = "always";
		};
		
		Install = {
			WantedBy = [ "graphical-session.target" ];
		};
	};
}