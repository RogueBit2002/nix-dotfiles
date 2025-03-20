{
    description = "Home-Manager Base Flake";

    inputs = {
        # Specify the source of Home Manager and Nixpkgs.
        nixpkgs.url = "github:nixos/nixpkgs/release-24.11";
        
        home-manager = {
            url = "github:nix-community/home-manager/release-24.11";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        hyprcursor = {
            url = "github:hyprwm/hyprcursor/v0.1.10";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        ags = {
            url = "github:aylur/ags/v2.0.1";
            inputs.nixpkgs.follows = "nixpkgs";
        };
    };

    outputs = { nixpkgs, home-manager, ... } @ inputs:
    let
        system = "x86_64-linux";
        pkgs = nixpkgs.legacyPackages.${system};

        mkHome = host: username: home-manager.lib.homeManagerConfiguration {
            inherit pkgs;

            extraSpecialArgs = { 
                flakeInputs = inputs;

				lxlib = { fromRoot = path: ./. + path; };
            };

            modules = [
				#This stuff doesn't need to be in a seperate file if it's small enough and fits here
                {
					nixpkgs.config.allowUnfree = true;
					programs.home-manager.enable = true;
					programs.bash.enable = true;
					programs.bash.profileExtra = ''
					clear
					fastfetch
					'';
					home = {
						stateVersion = "24.11";
					
						inherit username;
						homeDirectory = "/home/${username}";

						sessionVariables = {
							
						};
					};
				}
				
				
                ./modules/desktop-environment #This handles the base of hyprland, and handles widgets / stuff that isn't a (windowed) "application"
				./modules/applications 
				./modules/misc.nix
            ] ++ (import (./hosts + "/${host}") { inherit inputs; inherit host; inherit username; });
        };

		
    in {
        
        homeConfigurations."laurens@framework" = mkHome "framework" "laurens";
        homeConfigurations."laurens@workstation" = mkHome "workstation" "laurens";
    };
}
