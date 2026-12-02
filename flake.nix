{
  description = "Software-center app for NixOS based distros";

  inputs = {
    nixpkgs.url = "git+https://git.oss.uzinfocom.uz/xinux/nixpkgs?ref=nixos-unstable&shallow=1";

    flake-parts = {
      url = "git+https://git.oss.uzinfocom.uz/mirrors/flake-parts.git?shallow=1";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };

    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    git-hooks = {
      url = "github:cachix/git-hooks.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-appstream-data = {
      url = "github:bahrom04-lab/nixos-appstream-data-fork/update-icons";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs:
    let
      systems = [
        "aarch64-darwin"
        "aarch64-linux"
        "x86_64-linux"
      ];
    in
    inputs.flake-parts.lib.mkFlake
      {
        inherit inputs;
      }
      {
        imports = [
          inputs.treefmt-nix.flakeModule
          inputs.git-hooks.flakeModule
        ];

        inherit systems;

        perSystem =
          {
            self',
            pkgs,
            config,
            ...
          }:
          {
            packages = {
              nix-software-center = pkgs.callPackage ./packages/nix-software-center { inherit inputs; };
              default = self'.packages.nix-software-center;

              nixos-appstream-data = pkgs.callPackage ./packages/nixos-appstream-data {
                inherit inputs;
              };
            };

            devShells = {
              nix-software-center = pkgs.callPackage ./shells/nix-software-center {
                inherit inputs;
                preCommitCheck = config.pre-commit.shellHook;
              };
              default = self'.devShells.nix-software-center;

            };

            treefmt = {
              programs.nixfmt.enable = true;
              programs.rustfmt.enable = true;
            };

            pre-commit = {
              check.enable = true;
              settings.hooks = {
                treefmt = {
                  enable = true;
                  package = config.treefmt.build.wrapper;
                };
              };
            };
          };

        flake = {
          hydraJobs = {
            x86_64-linux = {
              nix-software-center = inputs.self.packages.x86_64-linux.nix-software-center;
              nixos-appstream-data = inputs.self.packages.x86_64-linux.nixos-appstream-data;
            };
          };
        };
      };
}
