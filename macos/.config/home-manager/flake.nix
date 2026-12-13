{
    description = "My Home Manager Flake";

    inputs = {
        nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
        home-manager = {
            url = "github:nix-community/home-manager";
            inputs.nixpkgs.follows = "nixpkgs";
        };
    };

    outputs = { self, nixpkgs, home-manager, ...}: {
        homeConfigurations = {
            "inter" = home-manager.lib.homeManagerConfiguration {
                # System is very important!
                pkgs = import nixpkgs {
                    system = "aarch64-darwin";
                    config = {
                        allowUnfree = true;
                    };
                };

                modules = [ ./home.nix ];
            };
        };

        packages.aarch64-darwin.default = self.homeConfigurations."inter".activationPackage;
    };
}
