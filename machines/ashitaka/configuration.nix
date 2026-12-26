{ pkgs, ... }:
{
  imports = [
    ../../nixos/azv-print.nix
    ../../nixos/dev.nix
    ../../nixos/disko/zfs.nix
    ../../nixos/display.nix
    # ../../nixos/home-assistant.nix
    # ../../nixos/nginx.nix
    ../../nixos/nvidia.nix
    ../../nixos/remote-decrypt.nix
    ../../nixos/shared.nix
    ../../nixos/systemd-boot.nix
    ../../nixos/nas.nix
    ../../nixos/nixos.nix
    ../../nixos/zenoh.nix
    ./rotate-cam.nix
  ];

  boot.binfmt.emulatedSystems = [ "aarch64-linux" ];
  boot.kernelModules = [ "hid_nintendo" ];

  disko.devices.disk = {
    main = {
      device = "/dev/disk/by-id/nvme-eui.0025385b4140cf80";
      name = "main-ab41b1b291c142a29d99aaf8f398f575";
    };
  };

  environment.systemPackages = [
    pkgs.distrobox
    # pkgs.factorio-space-age
  ];

  hardware.uinput.enable = true;
  home-manager.users.nim = import ./home.nix;

  networking = {
    extraHosts = "127.0.0.2 home-assistant.w";
    firewall.trustedInterfaces = [ "nixcache-lab" ];
    hosts = {
      "127.14.45.1" = [ "pfcalcul.laas.fr" ];
    };
    interfaces = {
      enp3s0 = {
        useDHCP = true;
      };
      "tinc.mars".ipv4.addresses = [
        {
          address = "10.0.55.205";
          prefixLength = 24;
        }
      ];
    };
  };

  programs = {
    singularity.enable = true;
    steam = {
      enable = true;
      gamescopeSession = {
        enable = true;
        args = [
          "-W"
          "3840"
          "-H"
          "2160"
        ];
      };
    };
  };

  services = {
    udev.extraRules = ''
      ENV{LIBINPUT_ATTR_KEYBOARD_DEBOUNCE_DELAY}="50"
    '';
    udev.packages = [ pkgs.steam ];

    joycond.enable = true;
  };

  stylix = {
    autoEnable = true;
    image = ../../bg/ashitaka-3.jpg;
  };

  swapDevices = [
    {
      device = "/dev/disk/by-uuid/10873738-2775-4908-907a-9379aed2e174";
    }
  ];

  # system.extraDependencies = [ pkgs.factorio-space-age.src ];

  users.users.nim.extraGroups = [
    "docker"
    "incus-admin"
    "lp"
    "scanner"
    "uinput"
  ];

  # virtualisation.docker.enableNvidia = true; silence warning, but was required
  hardware.nvidia-container-toolkit.enable = true;

  virtualisation = {
    docker.enable = true;
    incus.enable = true;
    # virtualbox.host = {
    #   enable = true;
    #   addNetworkInterface = false;
    #   enableKvm = true;
    # };
  };

  # clan dev tests
  nix = {
    distributedBuilds = true;
    settings = {
      auto-allocate-uids = true;
      experimental-features = [
        "auto-allocate-uids"
        "cgroups"
      ];
      system-features = [ "uid-range" ];
    };
  };
}
