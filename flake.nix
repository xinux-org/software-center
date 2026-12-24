{
  description = "Software-center app for NixOS based distros";

  inputs = {
    nixpkgs.url = "git+https://git.oss.uzinfocom.uz/xinux/nixpkgs?ref=nixos-unstable&shallow=1";

    flake-parts = {
      url = "git+https://git.oss.uzinfocom.uz/mirrors/flake-parts.git?shallow=1";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };

    treefmt-nix = {
      url = "git+https://git.oss.uzinfocom.uz/mirrors/treefmt-nix.git?shallow=1";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    git-hooks = {
      url = "git+https://git.oss.uzinfocom.uz/mirrors/git-hooks.nix.git?shallow=1";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-appstream-data = {
      url = "github:bahrom04-lab/nixos-appstream-data-fork/update-icons";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];

      imports = with inputs; [
        git-hooks.flakeModule
        treefmt-nix.flakeModule
        flake-parts.flakeModules.easyOverlay
      ];

      perSystem =
        {
          lib,
          pkgs,
          config,
          system,
          ...
        }:
        {
          _module.args.pkgs = import inputs.nixpkgs {
            inherit system;
            overlays = [
              (final: prev: {
                inherit (inputs.nixos-appstream-data.packages.${system}) nixos-appstream-data;
              })
            ];
          };

          overlayAttrs = {
            inherit (config.packages) nix-software-center;
          };

          packages = {
            default = config.packages.nix-software-center;
            nix-software-center = pkgs.stdenv.mkDerivation {
              pname = "nix-software-center";
              version = "0.5.0";

              src = [ ./. ];

              cargoDeps = pkgs.rustPlatform.fetchCargoVendor {
                src = ./.;
                hash = "sha256-aME6dOWhqQWvRT+9pW8J2XoD/XCkYUCF3PHzISOvT4U=";
              };

              nativeBuildInputs =
                with pkgs;
                [
                  git
                  meson
                  ninja
                  gettext
                  polkit
                  pkg-config
                  wrapGAppsHook4
                  libxdg_basedir
                  appstream-glib
                  desktop-file-utils
                ]
                ++ (with pkgs.rustPlatform; [
                  cargo
                  rustc
                  cargoSetupHook
                ]);

              buildInputs = with pkgs; [
                glib
                gtk4
                aws-lc
                sqlite
                openssl
                librsvg
                libxml2
                libadwaita
                gdk-pixbuf
                gtksourceview5
                adwaita-icon-theme
                desktop-file-utils
              ];

              patchPhase = ''
                substituteInPlace ./src/lib.rs \
                  --replace "./result/share/app-info" "${pkgs.nixos-appstream-data}/share/app-info"
              '';

              postInstall = ''
                mkdir -p $out/share/app-info/
                cp -r ${pkgs.nixos-appstream-data}/share/app-info/* $out/share/app-info/

                wrapProgram $out/bin/nix-software-center --prefix PATH : '${
                  lib.makeBinPath [
                    # provides gtk-launch
                    pkgs.gtk3
                    pkgs.sqlite
                    pkgs.gnome-console
                  ]
                }'
              '';
            };
          };

          devShells = {
            default = config.devShells.nix-software-center;
            nix-software-center = pkgs.mkShell {
              inherit (config.pre-commit) shellHook;

              # do not include polkit in devShell.
              inputsFrom = [
                (config.packages.nix-software-center.overrideAttrs (oldAttrs: {
                  nativeBuildInputs = lib.remove pkgs.polkit oldAttrs.nativeBuildInputs;
                }))
              ];

              packages = with pkgs; [
                nixd
                just
                clippy
                nixfmt
                rustfmt
                just-lsp
                rust-analyzer
              ];

              # Set Environment Variables
              RUST_SRC_PATH = "${pkgs.rustPlatform.rustLibSrc}";
              PKG_CONFIG_PATH = "${pkgs.polkit.dev}/lib/pkgconfig";
            };
          };

          treefmt = {
            programs.nixfmt.enable = true;
            programs.rustfmt.enable = true;
          };

          pre-commit = {
            check.enable = true;
            settings.hooks = {
              treefmt.enable = true;
            };
          };
        };

      flake.hydraJobs = {
        inherit (inputs.self.packages) x86_64-linux;
      };
    };
}
