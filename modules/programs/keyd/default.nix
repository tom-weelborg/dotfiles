{ lib, mkModule, ... }@args:
mkModule
  {
    modulePath = [
      "programs"
      "keyd"
    ];
    systemModule = {
      options = {
        enable = lib.mkEnableOption "Keyd";
        keyboards = lib.mkOption {
          type = lib.types.attrsOf (lib.types.submodule {
            options = {
              ids = lib.mkOption {
                type = lib.types.listOf lib.types.str;
                default = [ "*" ];
              };
              settings = lib.mkOption {
                type = lib.types.attrs;
              };
            };
          });
          default = {};
        };
      };
      mkConfig = { cfg }:
        lib.mkIf cfg.enable
        {
          services.keyd = {
            enable = true;

            keyboards = cfg.keyboards;
          };
        };
    };
  }
  args
