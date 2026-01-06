{
  description = "Nixos config flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nix-homebrew.url = "github:zhaofengli-wip/nix-homebrew";

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-darwin-linking = {
      url = "github:dwt/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      self,
      nix-darwin,
      nixpkgs,
      nix-homebrew,
      home-manager,
      nix-darwin-linking,
    }:
    {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/desktop
          inputs.home-manager.nixosModules.default
          {
            home-manager.useUserPackages = true;
            home-manager.users.harvywtf = import ./home/desktop.nix;
          }
        ];
      };

      darwinConfigurations."mfour" = nix-darwin.lib.darwinSystem {
        modules = [
          ./hosts/macos
          home-manager.darwinModules.home-manager
          nix-homebrew.darwinModules.nix-homebrew
          { disabledModules = [ "system/applications.nix" ]; }
          "${inputs.nix-darwin-linking}/modules/system/applications.nix"
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.havrydotdev = import ./home/shared.nix;
          }
          {
            nix-homebrew = {
              enable = true;
              enableRosetta = true;
              user = "havrydotdev";
              autoMigrate = true;
            };
          }
        ];
      };
    };
}
