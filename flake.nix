{
  description = "NixOS configuration for Milen";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-matterhorn.url = "github:NixOS/nixpkgs/3e2cf88148e732abc1d259286123e06a9d8c964a";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # Home Manager modules for the Umbriel session. Both are pinned to the
    # revisions nixpkgs packages (umbriel c89f677, noctalia v5.6.0) so the
    # modules and the pkgs.umbriel / pkgs.noctalia binaries stay in step, and
    # nixpkgs follows ours so nothing is built against a second nixpkgs.
    umbriel = {
      url = "github:noctalia-dev/umbriel/c89f67718ad03a3eff0f01d4830472a2c9bc4a98";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia = {
      url = "github:noctalia-dev/noctalia/v5.6.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nixpkgs-matterhorn, home-manager, umbriel, noctalia }:
  let
    system = "x86_64-linux";
    pkgs-matterhorn = import nixpkgs-matterhorn { inherit system; };
  in {
    nixosConfigurations.desktop = nixpkgs.lib.nixosSystem {
      inherit system;
      specialArgs = { inherit pkgs-matterhorn umbriel noctalia; };
      modules = [
        ./hosts/desktop/configuration.nix
        home-manager.nixosModules.home-manager
      ];
    };

    nixosConfigurations.laptop = nixpkgs.lib.nixosSystem {
      inherit system;
      specialArgs = { inherit pkgs-matterhorn umbriel noctalia; };
      modules = [
        ./hosts/laptop/configuration.nix
        home-manager.nixosModules.home-manager
      ];
    };
  };
}
