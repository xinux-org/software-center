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
    inputs:
    let

      inherit (inputs.nixpkgs) lib;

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
              nix-software-center = pkgs.stdenv.mkDerivation {
                pname = "nix-software-center";
                version = "0.5.0";

                src = [ ./. ];

                cargoDeps = pkgs.rustPlatform.fetchCargoVendor {
                  src = ./.;
                  hash = "sha256-wBP+GURaH4jJ/Uu/xyjSPOr4bBlPfLlu9UBDytigjhs=";
                };

                nativeBuildInputs =
                  with pkgs;
                  [
                    appstream-glib
                    desktop-file-utils
                    gettext
                    git
                    libxdg_basedir
                    meson
                    ninja
                    pkg-config
                    polkit
                    wrapGAppsHook4
                  ]
                  ++ (with pkgs.rustPlatform; [
                    cargo
                    cargoSetupHook
                    rustc
                  ]);

                buildInputs = with pkgs; [
                  adwaita-icon-theme
                  aws-lc
                  desktop-file-utils
                  gdk-pixbuf
                  glib
                  gtk4
                  gtksourceview5
                  libadwaita
                  librsvg
                  libxml2
                  openssl
                  sqlite
                  wayland

                  self'.packages.nixos-appstream-data
                ];

                patchPhase = ''
                  substituteInPlace ./src/lib.rs \
                      --replace "./result/share/app-info" "${self'.packages.nixos-appstream-data}/share/app-info"
                '';

                postInstall = ''
                  mkdir -p $out/share/app-info/
                  cp	-r ${self'.packages.nixos-appstream-data}/share/app-info/* $out/share/app-info/

                  wrapProgram $out/bin/nix-software-center --prefix PATH : '${
                    lib.makeBinPath [
                      pkgs.gnome-console
                      pkgs.gtk3 # provides gtk-launch
                      pkgs.sqlite
                    ]
                  }'
                '';
              };
              default = self'.packages.nix-software-center;

              nixos-appstream-data =
                inputs.nixos-appstream-data.packages."${pkgs.stdenv.hostPlatform.system}".nixos-appstream-data;
            };

            devShells = {
              nix-software-center = pkgs.mkShell {
                packages =
                  with pkgs;
                  [
                    cargo
                    clippy
                    just
                    just-lsp
                    nixd
                    nixfmt
                    rust-analyzer
                    rustPlatform.bindgenHook
                    rustc
                    rustfmt

                    appstream
                    cairo
                    desktop-file-utils
                    gdk-pixbuf
                    gobject-introspection
                    graphene
                    gtk4
                    gtksourceview5
                    libadwaita
                    librsvg
                    libxml2
                    meson
                    ninja
                    openssl
                    pandoc
                    pango
                    pkg-config
                    sqlite
                    wrapGAppsHook4
                  ]
                  ++ [ self'.packages.nixos-appstream-data ];

                shellHook = config.pre-commit.shellHook;

                # Set Environment Variables
                RUST_BACKTRACE = "full";
                RUST_SRC_PATH = "${pkgs.rust.packages.stable.rustPlatform.rustLibSrc}";
                PKG_CONFIG_PATH = "${pkgs.polkit.dev}/lib/pkgconfig";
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
