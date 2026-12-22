{
  clan.core.settings.state-version.enable = true;

  time.timeZone = "Europe/Paris";

  networking.hosts =
    let
      datcat = [
        "datcat.fr"
        "atuin.datcat.fr"
        "cloud.datcat.fr"
        "doc.datcat.fr"
        "keycloak.datcat.fr"
        "safe.datcat.fr"
        "traefik.datcat.fr"
        "tube.datcat.fr"
        "www.datcat.fr"
        "www.cloud.datcat.fr"
        "www.tube.datcat.fr"
      ];
    in
    {
      "91.224.148.52" = datcat;
      "2a03:7220:8080:3400::1" = datcat;
    };
}
