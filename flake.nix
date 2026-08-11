{
  description = "Roeduck's NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    niri-flake = {
      url = "github:sodiboo/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, niri-flake, ... }:
    {
      nixosConfigurations = {
      	
	niri-config = nixpkgs.lib.nixosSystem {
	  system = "x86_64-linux";

	  modules = [
	    ./configuration.nix

	    niri-flake.nixosModules.niri

	    home-manager.nixosModules.home-manager
	  ];
	};

	kde-config = nixpkgs.lib.nixosSystem {
	  system = "x86_64-linux";

	  modules = [
	    ./configuration.nix.backup
	  ];
	};
      };
    };
}
