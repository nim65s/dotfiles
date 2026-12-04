{
  description = "My dotfiles";

  inputs = {
    # alloria.url = "github:nim65s/alloria";
    clan-core = {
      url = "https://git.clan.lol/clan/clan-core/archive/main.tar.gz";
      inputs = {
        flake-parts.follows = "flake-parts";
        nixpkgs.follows = "nixpkgs";
        treefmt-nix.follows = "treefmt-nix";
      };
    };

    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
    flake-utils = {
      url = "github:numtide/flake-utils";
      inputs.systems.follows = "clan-core/systems";
    };
    flakoboros = {
      url = "github:gepetto/flakoboros";
      inputs.flake-parts.follows = "flake-parts";
      inputs.treefmt-nix.follows = "treefmt-nix";
    };
    home-manager = {
      url = "github:nix-community/home-manager/refs/pull/9855/merge";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-ros.follows = "nix-ros-overlay/nixpkgs";
    nixpkgs-vim.follows = "nixvim/nixpkgs";
    nix-ros-overlay = {
      url = "github:lopsided98/nix-ros-overlay/develop";
      inputs = {
        flake-utils.follows = "flake-utils";
      };
    };
    nixvim = {
      url = "github:nix-community/nixvim";
      inputs = {
        flake-parts.follows = "flake-parts";
        systems.follows = "clan-core/systems";
      };
    };
    nur = {
      url = "github:nix-community/nur";
      inputs = {
        flake-parts.follows = "flake-parts";
        nixpkgs.follows = "nixpkgs";
      };
    };
    nuschtosSearch = {
      url = "github:NuschtOS/search";
      inputs = {
        flake-utils.follows = "flake-utils";
        nixpkgs.follows = "nixpkgs";
      };
    };
    stylix = {
      url = "github:nix-community/stylix";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        nur.follows = "nur";
        systems.follows = "clan-core/systems";
        flake-parts.follows = "flake-parts";
      };
    };
    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    uboot-bpi-r4 = {
      url = "github:K900/u-boot/bpi-r4";
      flake = false;
    };
  };

  outputs =
    inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } (
      { lib, self, ... }:
      {
        imports = [
          inputs.clan-core.flakeModules.default
          inputs.treefmt-nix.flakeModule
        ];

        clan = {
          inventory = {
            instances = {
              monitoring = {
                roles.server = {
                  machines.calcifer = { };
                  settings = {
                    grafana.enable = true;
                    host = "iot.saurel.me";
                  };
                };
                roles.client = {
                  tags.all = { };
                  settings.useSSL = true;
                };
              };
              # mycelium = {
              #   roles.peer = {
              #     tags.all = { };
              #   };
              # };
              users-root = {
                module.name = "users";
                roles.default = {
                  tags.all = { };
                  settings.user = "root";
                };
              };
              users-doud = {
                module.name = "users";
                roles.default = {
                  machines.hattori = { };
                  machines.solarium = { };
                  settings.user = "doud";
                };
              };
              users-nim = {
                module.name = "users";
                roles.default = {
                  tags.all = { };
                  settings.user = "nim";
                };
              };
              users-fil = {
                module.name = "users";
                roles.default = {
                  machines.fix = { };
                  settings.user = "fil";
                };
              };
              users-martine = {
                module.name = "users";
                roles.default = {
                  machines.tipunch = { };
                  settings.user = "martine";
                };
              };
              users-mimi = {
                module.name = "users";
                roles.default = {
                  machines.hattori = { };
                  settings.user = "mimi";
                };
              };
              sshd = {
                roles.client = {
                  settings.certificate.searchDomains = [
                    "azv"
                    "w"
                  ];
                  tags.all = { };
                };
                roles.server = {
                  settings.certificate.searchDomains = [
                    "azv"
                    "w"
                  ];
                  settings.authorizedKeys = {
                    "upe" =
                      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGBbE5nRZpgFdZJgC+hTzdyYLxKUBY59WFYOQ/O1oxwc gsaurel@upepesanke";
                    "ashitaka" =
                      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINlKH10l4IazTlC2UC0HV44iw/p7w7ufxaOk7VLX9vTG nim@ashitaka";
                    "yupa" =
                      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFPWyZK9yJEyY7DqxN+A2h4+LccOoZGt2OdWEYvwzXzT nim@yupa";
                    "sk1" =
                      "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIOwQHhg10BZUogtkz+MlOsnmQER2Kkf9YjL3taOcNtbJAAAABHNzaDo= nim@sk1";
                  };
                  tags.all = { };
                };
              };
              wifi = {
                roles.default = {
                  machines.fix = { };
                  machines.hattori = { };
                  machines.solarium = { };
                  machines.tatsuo = { };
                  machines.tipunch = { };
                  machines.yupa = { };
                  settings.networks = {
                    antagnac = { };
                    azv = { };
                    azvfp = { };
                    baroustan.keyMgmt = "sae";
                    bouys = { };
                    bsc = { };
                    healoria = { };
                    kekeno = { };
                    kessica = { };
                    laas_welcome.autoConnect = false;
                    lacroix = { };
                    lavelanet = { };
                    marsrovers = { };
                    neofarm = { };
                    perseverance = { };
                    picto_cne = { };
                    prades = { };
                    sabliere = { };
                    share_fil = { };
                    share_nim = { };
                    toffan = { };
                    zhurong = { };
                  };
                };
              };
              wifi-rovers = {
                module.name = "wifi";
                roles.default = {
                  machines.perseverance = { };
                  machines.zhurong = { };
                  settings.networks = {
                    azv = { };
                    marsrovers = { };
                  };
                };
              };
              wifi-laas = {
                module.name = "wifi";
                roles.default = {
                  machines.yupa = { };
                  settings.networks = {
                    eduroam_gsaurel.autoConnect = false;
                    laas_secure_gsaurel = { };
                  };
                };
              };
              w = {
                module.name = "wireguard";
                module.input = "clan-core";
                roles.controller.machines = {
                  calcifer.settings.endpoint = "w.saurel.me";
                };
                roles.peer.machines = {
                  ashitaka = { };
                  bpi-r4 = { };
                  fix = { };
                  hattori = { };
                  healoriaspi = { };
                  perseverance = { };
                  solarium = { };
                  spare = { };
                  tatsuo = { };
                  tipunch = { };
                  yupa = { };
                  zhurong = { };
                };
              };
            };
          };
          meta = {
            name = "nim65s";
            domain = "w";
          };
          specialArgs = {
            inherit (inputs)
              home-manager
              nixpkgs
              nixvim
              stylix
              uboot-bpi-r4
              ;
            flake = self;
          };
        };
        perSystem =
          {
            inputs',
            pkgs,
            self',
            system,
            ...
          }:
          {
            _module.args.pkgs = import inputs.nixpkgs {
              inherit system;
              config = {
                allowUnfree = true;
              };
              overlays = lib.attrValues self.overlays;
            };
            checks =
              let
                homes = lib.mapAttrs' (
                  n: v: lib.nameValuePair "hm-${n}" v.activationPackage
                ) self'.legacyPackages.homeConfigurations;
                nixos = lib.mapAttrs' (n: v: lib.nameValuePair "nixos-${n}" v.config.system.build.toplevel) (
                  lib.filterAttrs (_n: v: v.pkgs.stdenv.hostPlatform.system == system) self.nixosConfigurations
                );
                packages = lib.mapAttrs' (n: lib.nameValuePair "package-${n}") self'.packages;
                shells = lib.mapAttrs' (n: lib.nameValuePair "shell-${n}") self'.devShells;
              in
              lib.filterAttrs (_n: v: v.meta.available && !v.meta.broken) (shells // homes // nixos // packages);
            devShells = {
              default = pkgs.mkShell {
                packages = [
                  self'.packages.clan-cli
                  pkgs.nix-fast-build
                ];
                CLAN_DIR = "/home/nim/dotfiles";
              };
            }
            // (
              let
                llvm = pkgs.llvmPackages_22;
                gcc = {
                  stdenv = pkgs.gcc16Stdenv;
                };
              in
              lib.mapAttrs (
                _n: v:
                (pkgs.mkShell.override { inherit (v) stdenv; }) {
                  packages = [
                    llvm.clang-tools
                    pkgs.cmake
                    pkgs.gdb
                    pkgs.gdbgui
                  ]
                  ++ lib.optionals v.stdenv.cc.isClang [ llvm.openmp ];
                }
              ) { inherit gcc llvm; }
            );
            legacyPackages = pkgs // {
              homeConfigurations =
                let
                  homeConfiguration =
                    modules:
                    inputs.home-manager.lib.homeManagerConfiguration {
                      inherit modules pkgs;
                      extraSpecialArgs = {
                        inherit (inputs)
                          nixvim
                          stylix
                          ;
                      };
                    };
                in
                {
                  "gsaurel" = homeConfiguration [
                    ./home/nim/main.nix
                    ./home/nim/lab.nix
                  ];
                  "gsaurel@upepesanke" = homeConfiguration [
                    ./home/nim/upepesanke
                  ];
                };
            };

            packages = {
              inherit (pkgs)
                ros2cli
                cmeel
                dockgen
                exif-diff
                gazebros2nix
                git-fork-clone
                git-objects-cache
                iosevka-aile
                iosevka-etoile
                iosevka-term
                jrl-cmakemodules-scripts
                nix-diff-rs
                nixook
                nurl
                pmapnitor
                pratches
                pre-commit-sort
                tailstamp
                templup
                ;
              inherit (inputs'.home-manager.packages) home-manager;
              inherit (inputs'.clan-core.packages) clan-cli;
              nixvim =
                (inputs.nixvim.lib.evalNixvim {
                  inherit system;
                  modules = [ (import ./shared/nixvim.nix { inherit lib pkgs; }) ];
                }).config.build.package;
            };
            treefmt = {
              projectRootFile = "flake.nix";
              programs = {
                deadnix.enable = true;
                keep-sorted.enable = true;
                mdformat.enable = true;
                nixfmt.enable = true;
                nixf-diagnose.enable = true;
                ruff = {
                  check = true;
                  format = true;
                };
                rustfmt.enable = true;
                yamlfmt.enable = true;
              };
            };
          };
        flake = {
          inherit (inputs.nixpkgs) lib;
          overlays = {
            default = import ./overlay.nix {
              inherit (inputs)
                flakoboros
                nixpkgs-ros
                nix-ros-overlay
                ;
            };
            nur = inputs.nur.overlays.default;
          };
        };
        systems = [
          "x86_64-linux"
          "aarch64-linux"
        ];
      }
    );
}
