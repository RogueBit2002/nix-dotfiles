{
	description = "Home-Manager configuration";

	inputs = {
		nixpkgs.url = "github:nixos/nixpkgs/nixos-25.05";

		home-manager = {
			url = "github:nix-community/home-manager/release-25.05";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		hyprcursor = {
			url = "github:hyprwm/hyprcursor/v0.1.13";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		ags = {
			url = "github:aylur/ags/v2.3.0";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};
	
	outputs = { nixpkgs, home-manager, ... } @ inputs: let
		system = "x86_64-linux";
		pkgs = import nixpkgs { inherit system; config.allowUnfree = true; };
	in {
		# Might rework this so it also supports ./homes/<username>.nix and ./homes/<username>@<host>.nix

		homeConfigurations = let
			content = builtins.readDir ./homes;
			/*userModules = let
				folders = builtins.filter (f: content.${f} == "directory" && !(nixpkgs.lib.hasInfix "@" f)) (builtins.attrNames content);
				#builtins.filter (f: content.${f} == "directory" && !(nixpkgs.lib.hasInfix "@" f)) (builtins.attrNames content);
			in [];*/
			userModules = builtins.filter (f: content.${f} == "directory" && !(nixpkgs.lib.hasInfix "@" f)) (builtins.attrNames content);
			homes = builtins.filter (f: content.${f} == "directory" && (nixpkgs.lib.hasInfix "@" f)) (builtins.attrNames content);
		in builtins.foldl' (acc: home: let
			username = builtins.elemAt (builtins.split "@" home) 0;
		in acc // { 
			"${home}" = home-manager.lib.homeManagerConfiguration {
				inherit pkgs;

				extraSpecialArgs = {
					inherit inputs;
					root = ./.;
				};

				modules = [
					{
						programs.home-manager.enable = true;
						
						home = {
							inherit username;
							homeDirectory = "/home/${username}";
							stateVersion = "25.05";
						};
					}
					./common
					./homes/${home}
				] ++ (if builtins.elem username userModules then [ ./homes/${username} ] else []);
			};
		}
		) {} homes;
		/*
		homeConfiguratinos = let
			homes = let
				content = builtins.readDir ./homes;
			in builtins.filter (f: content.${f} == "directory") (builtins.attrNames content);		
		in builtins.foldl' (acc: home: let
				parts = builtins.split "@" home;
				username = builtins.elemAt parts 0;
				host = builtins.elemAt parts 1;
			in acc // {
			"${home}" = home-manager.lib.homeManagerConfiguration {
				inherit pkgs;
				
				extraSpecialArgs = {
					inherit inputs;
					root = ./.;
				};
				modules = [
					{
						programs.home-manager.enable = true;
						programs.bash.enable = true;
	
						home = {
							inherit username;
							homeDirectory = "/home/${username}";
							stateVersion = "25.05";
						};
					}
					./common
					./homes/${home}
				];
			};
		}) {} homes*/
	};
}
