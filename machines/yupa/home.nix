{
  config,
  pkgs,
  ...
}:
{
  imports = [
    ../../home/nim/main.nix
    ../../home/nim/dev.nix
  ];

  nim-home = {
    niri = [ ./niri.kdl ];
  };

  programs = {
    rmpc.config = ''
      (
        address = "spare.w:6600",
      )
    '';
    thunderbird.profiles.nim.settings = {
      "mail.pane_config.dynamic" = 1;
    };
  };

  xdg.autostart = {
    enable = true;
    entries = [
      "${config.programs.firefox.finalPackage}/share/applications/firefox-devedition.desktop"
      # "${lib.head config.programs.element-desktop.package.desktopItems}/share/applications/element-desktop.desktop"
      "${pkgs.sable-desktop}/share/applications/moe.sable.client.desktop"
      "${config.programs.thunderbird.package}/share/applications/thunderbird.desktop"
    ];
  };
}
