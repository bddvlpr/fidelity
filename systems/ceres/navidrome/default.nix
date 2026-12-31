{ config, ... }: {
  sops.secrets."navidrome/env" = {
    owner = config.services.navidrome.user;
  };

  services.navidrome = {
    enable = true;

    environmentFile = config.sops.secrets."navidrome/env".path;

    withPlugins =
      p: with p; [
        discord-rich-presence
        lyrics-plugin
      ];

    settings = {
      BaseUrl = "https://music.bddvlpr.cloud";
      MusicFolder = "/mnt/media/v1/library/music/";
      LyricsPriority = ".ttml,.yaml,.yml,.elrc,.lrc,.srt,.txt,embedded,nd-lyrics";
    };
  };

  services.nginx.virtualHosts."music.bddvlpr.cloud" = {
    enableACME = true;
    forceSSL = true;
    locations."/" = {
      proxyPass = "http://127.0.0.1:${toString config.services.navidrome.settings.Port}/";
      proxyWebsockets = true;
    };
  };
}
