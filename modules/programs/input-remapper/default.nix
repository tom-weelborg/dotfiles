{ lib, mkModule, pkgs, ... }@args:
mkModule
  {
    modulePath = [
      "programs"
      "input-remapper"
    ];
    systemModule = {
      options = {
        enable = lib.mkEnableOption "Input Remapper";
      };
      mkConfig = { cfg }:
        lib.mkIf cfg.enable
        {
          services.input-remapper = {
            enable = true;
          };
        };
    };
  }
  args
