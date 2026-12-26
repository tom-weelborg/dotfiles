{ lib, mkModule, ... }@args:
mkModule
  {
    modulePath = [
      "programs"
      "gaming"
      "grand-theft-auto-v"
    ];
    systemModule = {
      options = {
        enable = lib.mkEnableOption "Grand Theft Auto V";
      };
      mkConfig = { cfg }:
        lib.mkIf cfg.enable
        {
          networking.hosts = {
            "0.0.0.0" = [
              "paradise-s1.battleye.com"
              "test-s1.battleye.com"
              "paradiseenhanced-s1.battleye.com"
            ];
          };
        };
    };
  }
  args
