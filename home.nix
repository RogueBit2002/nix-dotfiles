{ flakeInputs, pkgs, lib, ... }:

{
	nixpkgs.config.allowUnfree = true;

	programs.home-manager.enable = true;


	programs.vscode = {
		enable = true;

		extensions = [ pkgs.vscode-extensions.bbenoist.nix ];
	};
	
	programs.bash = {
		enable = true;
	};

	home = {

		/*
		xdg.mimeApps = {
    		enable = true;
    		defaultApplications = {
      			"inode/directory" = ["evince.desktop"];
    		};
  		};*/

		stateVersion = "24.11";
		username = "laurens";
		homeDirectory = "/home/laurens";
	
		sessionVariables = {
			DOTFILES = toString ./.;
		}; 

		packages = with pkgs; [
			hello
			#firefox
			
			(xfce.thunar.override { 
				thunarPlugins = [ xfce.thunar-archive-plugin ];
			})
			
			file-roller
			gnome-software
			bemenu

			gnome-text-editor
			gnome-software

			#(pkgs.callPackage ./hyprcursor-bibata.nix { homeDir = config.home.homeDirectory; })
		];
	};
}
