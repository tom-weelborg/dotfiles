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
        hardwareAcceleration = lib.mkOption {
          type = lib.types.nullOr (lib.types.submodule {
            options = {
              type = lib.mkOption {
                type = lib.types.enum [ "amf" "qsv" "nvenc" "v4l2m2m" "vaapi" "rkmpp" ];
              };
              device = lib.mkOption {
                type = lib.types.path;
              };
              requiredGraphicsPackages = lib.mkOption {
                type = lib.types.listOf lib.types.package;
                default = [];
              };
            };
          });
          default = null;
        };
      };
      mkConfig = { cfg }:
        lib.mkIf cfg.enable (
          lib.mkMerge [
            {
              services.jellyfin = {
                enable = true;
                openFirewall = cfg.openFirewall;
                user = cfg.user.name;
                group = cfg.group.name;
                hardwareAcceleration = lib.mkIf (cfg.hardwareAcceleration != null) {
                  enable = true;
                  type = cfg.hardwareAcceleration.type;
                  device = cfg.hardwareAcceleration.device;
                };
                forceEncodingConfig = false; # This may be enabled once after configuration changes.
              };

              users = {
                users.${cfg.user.name} = {
                  uid = cfg.user.uid;
                  extraGroups = [
                    "render"
                    "video"
                  ];
                };
                groups.${cfg.group.name} = {
                  gid = cfg.group.gid;
                };
              };
            }

            (lib.mkIf (cfg.hardwareAcceleration != null) {
              hardware.graphics = {
                enable = true;
                extraPackages = cfg.hardwareAcceleration.requiredGraphicsPackages;
              };
            })
          ]
        );
    };
  }
  args
