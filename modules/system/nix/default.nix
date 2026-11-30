{ lib, mkModule, ... }@args:
mkModule
  {
    modulePath = [
      "system"
      "nix"
    ];
    systemModule = {
      options = {
        access-tokens-path = lib.mkOption {
          type = lib.types.nullOr lib.types.str;
          default = null;
        };
        experimental-features = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [
            "nix-command"
            "flakes"
          ];
        };
        gc = {
          automatic = lib.mkEnableOption "automatic garbage collection";
          dates = lib.mkOption {
            type = lib.types.either lib.types.str (lib.types.listOf lib.types.str);
            default = "weekly";
          };
          options = lib.mkOption {
            type = lib.types.str;
            default = "--delete-older-than 7d";
          };
        };
      };
      mkConfig = { cfg }:
        lib.mkMerge [
          {
            nix = {
              settings = {
                experimental-features = cfg.experimental-features;
              };
              gc = {
                inherit
                  (cfg.gc)
                  automatic
                  dates
                  options
                  ;
              };
            };
          }
          (lib.mkIf (cfg.access-tokens-path != null) {
            nix.extraOptions = ''
              !include ${cfg.access-tokens-path}
            '';
          })
        ];
    };
  }
  args
