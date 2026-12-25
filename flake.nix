{
  description = "flake for my system";

    nixConfig = {
      extra-substituters = [
        "https://cache.forall.systems"
      ];

      extra-trusted-public-keys = [
        "cache.forall.systems:5PmD7QO4MSF8YgyRZtkSGXRDo96H3bybIf2SsQh8ScI="
      ];
    };


  inputs = {

    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-26.05";

    affinity-nix = {
      url = "github:mrshmllow/affinity-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";

    dux-greeter = {
      url = "github:duxlabs-dev/dux-greeter";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    dux-files = {
      url = "github:duxlabs-dev/dux-files";
      inputs.nixpkgs.follows = "nixpkgs";
    };


  };

  outputs = inputs: {
    nixosConfigurations = {
      l490-kr = inputs.nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ({ ... }: {
            nixpkgs.overlays = [
              inputs.affinity-nix.overlays.default
            ];
          })

          ./configuration.nix
          ./packages.nix

          inputs.nix-flatpak.nixosModules.nix-flatpak
          inputs.dux-greeter.nixosModules.default
          # inputs.dux-files.homeModules.default
          ./niri.nix
        ];
      };
    };
  };
}

