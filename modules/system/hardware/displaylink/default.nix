{ lib, mkModule, pkgs, ... }@args:
mkModule
  {
    modulePath = [
      "system"
      "hardware"
      "displaylink"
    ];
    systemModule = {
      options = {
        enable = lib.mkEnableOption "displaylink";
      };
      mkConfig = { cfg }:
        lib.mkIf cfg.enable
        {
          environment.systemPackages = with pkgs; [
            displaylink
          ];

          services.xserver.videoDrivers = [
            "displaylink"
          ];

          systemd.services.dlm.wantedBy = [
            "multi-user.target"
          ];
        };
    };
  }
  args
