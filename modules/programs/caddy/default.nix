{ lib, mkModule, ... }@args:
let
  enableOptionDescription = "caddy";
in
mkModule
  {
    modulePath = [
      "programs"
      "caddy"
    ];
    systemModule = {
      options = {
        enable = lib.mkEnableOption enableOptionDescription;
        openFirewall = lib.mkOption {
          type = lib.types.bool;
          default = false;
        };
        virtualHosts = lib.mkOption {
          type = lib.types.attrsOf (lib.types.submodule {
            options = {
              serverAliases = lib.mkOption {
                type = lib.types.listOf lib.types.str;
                default = [];
              };
              extraConfig = lib.mkOption {
                type = lib.types.lines;
              };
            };
          });
          default = {};
        };
      };
      mkConfig = { cfg }:
        lib.mkIf cfg.enable
        {
          services.caddy = {
            enable = true;
            openFirewall = cfg.openFirewall;
            virtualHosts = cfg.virtualHosts;
          };
        };
    };
  }
  args
