{ config, pkgs, root, ... }: {
    imports = [
        
        ../../bundles/desktop-environment

		#essentials
		((import  ../../bundles/essentials) "essentials")

        #gaming
		../../modules/steam
		../../modules/discord
		
		#coding
		../../modules/vscode
		
		#office
		../../modules/thunderbird
		../../modules/libreoffice
    ];
   
    essentials = {
		enable = true;
	};

	_bundle.desktopEnvironment = {
		enable = true;
		monitors = {
			#Left
			"DP-10" = {
				rotation = 1;
				scale = 0.8;
				resolution = "1920x1080";
				refreshRate = 74.97;
				position = "0x0";
				wallpaper = ../../resources/wallpapers/desert/desert_left.png;
				workspaces = [ 5 6 7 ];
			};

			#Center
			"DP-1" = {
				resolution = "2560x1440";
				refreshRate = 180;
				position = "1350x0";
				wallpaper = ../../resources/wallpapers/desert/desert_center.png;
				workspaces = [ 1 2 3 4 ];
			};

			#Right
			"DP-9" = {
				rotation = 3;
				scale = 0.8;
				resolution = "1920x1080";
				refreshRate = 74.97;
				position = "${toString (1350 + 2560)}x0";
				wallpaper = ../../resources/wallpapers/desert/desert_right.png;
				workspaces = [ 8 9 10 ];
			};
		};
	};

    home.packages = [ pkgs.gimp3-with-plugins ];
}
