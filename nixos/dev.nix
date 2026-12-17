{
  lib,
  pkgs,
  nixvim,
  ...
}:
{
  imports = [
    nixvim.nixosModules.nixvim
  ];

  environment = {
    etc."xdg/kwalletrc".text = ''
      [Wallet]
      Enabled=false
    '';
    systemPackages = [
      pkgs.gruvbox-plus-icons
    ];
  };

  programs.nixvim = import ../shared/nixvim.nix { inherit lib pkgs; } // {
    enable = true;
    defaultEditor = true;
  };

  services = {
    earlyoom = {
      enable = true;
      enableNotifications = true;
      extraArgs = [
        "--prefer"
        "(^|/)(cc|cpp|gcc|g++|cc1|cc1plus|clang|clang++)$"
      ];
    };
  };
}
