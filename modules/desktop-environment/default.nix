{ config, pkgs, ... }:

{
    xdg.enable = true;
	
	xdg.portal = {
		enable = true;
 		configPackages = [ pkgs.gnome-session ]; #Not sure about this one
		extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
	};

	imports = [
		./hyprland
		./widgets
		
		./polkit-agent.nix
		./terminal.nix
		./cursor.nix
	];

	
	home.sessionVariables = {
		NIXOS_OZONE_WL = 1;
		WLR_NO_HARDWARE_CURSORS=1;
	};

	gtk = {
		enable = true;
		
		theme = {
        	name = "Adwaita-dark";
        	package = pkgs.gnome-themes-extra;
		};
	};



	/*
	Sorting by file type is annoying when managing projects

	Downloads and screenshots might be the only directories I'd want in $HOME
	*/

	xdg.userDirs = let
		base = "${config.home.homeDirectory}";
		misc = "${base}/xdg/misc";
	in {
		enable = true;
		createDirectories = true;
		
		#Things I'll actually use
		download = "${base}/downloads";
		extraConfig.XDG_SCREENSHOT_DIR = "${base}/screenshots";
		
		documents = "${misc}";
		pictures = "${misc}";
		videos = "${misc}";
		music = "${misc}";
		desktop = "${misc}";

		templates = "${base}/xdg/templates";
		publicShare = "${base}/xdg/public";		
	};
}