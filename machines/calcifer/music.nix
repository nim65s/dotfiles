{
  ...
}:
{
  services = {
    music-assistant = {
      enable = true;
      providers = [
        "listenbrainz_scrobble"
        "lrclib"
        "sendspin"
      ];
    };
  };
}
