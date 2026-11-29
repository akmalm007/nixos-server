{
    description = "NixOS for Server";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
        disko = {
          url = "github:nix-community/disko";
          inputs.nixpkgs.follows = "nixpkgs";
        };
        home-manager = {
            url = "github:nix-community/home-manager";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        nixos-facter-modules.url = "github:numtide/nixos-facter-modules";
    };

    outputs =
      {
        nixpkgs,
        disko,
        nixos-facter-modules,
        home-manager,
        ...
      }:
      {
        # Use this for all other targets
        # nixos-anywhere --flake .#generic --generate-hardware-config nixos-generate-config ./hardware-configuration.nix <hostname>
        nixosConfigurations.vps1 = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            disko.nixosModules.disko
            ./disk-config.nix
            ./configuration.nix
            ./hardware-configuration.nix
            ./game-server.nix
            home-manager.nixosModules.home-manager
            {
                home-manager = {
                    useGlobalPkgs = true;
                    useUserPackages = true;
                    users.akmal = import ./home.nix;
                    backupFileExtension = "backup";
                };
            }
          ];
        };

      };
}
