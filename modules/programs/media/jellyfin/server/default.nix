{ lib, mkModule, ... }@args:
mkModule
  {
    modulePath = [
      "programs"
      "media"
      "jellyfin"
      "server"
    ];
    systemModule = {
      options = {
        enable = lib.mkEnableOption "jellyfin-server";
        openFirewall = lib.mkOption {
          type = lib.types.bool;
          default = false;
        };
        user = {
          uid = lib.mkOption {
            type = lib.types.ints.unsigned;
            default = 400;
          };
          name = lib.mkOption {
            type = lib.types.str;
            default = "jellyfin";
          };
        };
        group = {
          gid = lib.mkOption {
            type = lib.types.ints.unsigned;
            default = 400;
          };
          name = lib.mkOption {
            type = lib.types.str;
            default = "jellyfin";
          };
        };
      };
      mkConfig = { cfg }:
        lib.mkIf cfg.enable
        {
          services.jellyfin = {
            enable = true;
            openFirewall = cfg.openFirewall;
            user = cfg.user.name;
            group = cfg.group.name;
          };

          users = {
            users.${cfg.user.name} = {
              uid = cfg.user.uid;
            };
            groups.${cfg.group.name} = {
              gid = cfg.group.gid;
            };
          };
        };
    };
  }
  args
