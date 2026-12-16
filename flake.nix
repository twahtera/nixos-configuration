{
  description = "Nixos configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      # The `follows` keyword in inputs is used for inheritance.
      # Here, `inputs.nixpkgs` of home-manager is kept consistent with
      # the `inputs.nixpkgs` of the current flake,
      # to avoid problems caused by different versions of nixpkgs.
      inputs.nixpkgs.follows = "nixpkgs";
    };
    microvm = {
      url = "github:microvm-nix/microvm.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs = { self, nixpkgs, home-manager, ... }@inputs: {

    nixosConfigurations.furikawari = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      system = "x86_64-GNU/Linux";
      modules = [
        ./furikawari/configuration.nix
        ./common.nix
        ./home.nix
      ];
    };

    nixosConfigurations.sabaki = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      system = "x86_64-GNU/Linux";
      modules = [
        ./sabaki/configuration.nix
        ./common.nix
        ./home.nix
      ];
    };
    
    nixosConfigurations.kaketsugi = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      system = "x86_64-GNU/Linux";
      modules = [
        ./kaketsugi/configuration.nix
        ./common.nix
        inputs.microvm.nixosModules.host
        ./modules/claude-sandbox.nix
        ./home.nix
        ./modules/no-screen-blank-on-fullscreen.nix
      ];
    };
  };
}
