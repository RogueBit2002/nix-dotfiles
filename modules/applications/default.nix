{ config, pkgs, ... }:

{
	programs.vscode = {
		enable = true;
		extensions = [ pkgs.vscode-extensions.bbenoist.nix ];
	};

	programs.firefox.enable = true;
	
	home.packages = with pkgs; [
		(xfce.thunar.override { 
			thunarPlugins = [ xfce.thunar-archive-plugin ];
		})
		
		file-roller
		gnome-software

		gnome-text-editor
		gnome-software
		nerdfonts

		blender

		neovim
		discord
	];
}
