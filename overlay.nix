{
  flakoboros,
  nixpkgs-ros,
  nix-ros-overlay,
  ...
}:
final: prev:
let
  lib = final.lib // {
    inherit (flakoboros.lib) tmpOverride;
  };

  rosPkgs = import nixpkgs-ros {
    inherit (final.stdenv.hostPlatform) system;
    overlays = [ nix-ros-overlay.overlays.default ];
  };
in
{
  inherit (rosPkgs.python3Packages) bloom rosdep;
  inherit (flakoboros.packages."${final.stdenv.system}") flakoboros;

  # https://github.com/NixOS/nixpkgs/pull/607276
  deluge-gtk = prev.deluge-gtk.overrideAttrs {
    pname = "deluge";
  };
  nix-du = prev.nix-du.overrideAttrs { doCheck = false; };
  # https://github.com/NixOS/nixpkgs/pull/607305
  iosevka = prev.iosevka.overrideAttrs (super: {
    buildPhase =
      builtins.replaceStrings [ "--targets ttf::\"$pname\" --" ] [ "-- ttf::\"$pname\"" ]
        super.buildPhase;
  });

  ethercat = prev.ethercat.overrideAttrs (super: {
    configureFlags = (super.configureFlags or [ ]) ++ [
      "--with-kmod-dir=${final.kmod}/bin"
      "--with-ip-cmd=${lib.getExe' final.iproute2 "ip"}"
    ];
    postPatch = (super.postPatch or "") + ''
      substituteInPlace script/ethercatctl.in --replace-fail \
        "awk" "${lib.getExe final.gawk}"
    '';
  });

  pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
    (
      python-final: _python-prev:
      lib.filesystem.packagesFromDirectoryRecursive {
        inherit (python-final) callPackage;
        directory = ./py-pkgs;
      }
    )
  ];

  ros2cli =
    with rosPkgs.rosPackages.rolling;
    rosPkgs.stdenv.mkDerivation {
      pname = "ros2cli";
      inherit (ros2cli) version;

      dontUnpack = true;
      dontConfigure = true;
      dontBuild = true;
      dontWrapQtApps = true;
      doCheck = false;

      nativeBuildInputs = [ rosPkgs.makeWrapper ];
      buildInputs = [
        ros2action
        ros2cli
        ros2component
        ros2controlcli
        ros2doctor
        ros2interface
        ros2lifecycle
        # ros2log
        ros2multicast
        ros2node
        ros2param
        ros2pkg
        ros2run
        ros2service
        ros2topic
      ];

      installPhase = ''
        makeWrapper '${ros2cli}/bin/ros2' "$out/bin/ros2" \
          --prefix PYTHONPATH : "$PYTHONPATH"
      '';
    };
}
// prev.lib.filesystem.packagesFromDirectoryRecursive {
  inherit (final) callPackage;
  directory = ./pkgs;
}
