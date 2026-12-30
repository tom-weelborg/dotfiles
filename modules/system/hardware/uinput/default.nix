{ lib, mkModule, ... }@args:
let
  enableOptionDescription = "uinput";
in
mkModule
  {
    modulePath = [
      "system"
      "hardware"
      "uinput"
    ];
    systemModule = {
      options = {
        enable = lib.mkEnableOption enableOptionDescription;
      };
      mkConfig = { cfg }:
        lib.mkIf cfg.enable
        {
          hardware.uinput = {
            enable = true;
          };
        };
    };
    userModule = {
      options = {
        enable = lib.mkEnableOption enableOptionDescription;
      };
      mkConfig = { cfg, username }:
        lib.mkIf cfg.enable
        {
          users.users.${username}.extraGroups = [
            "input"
            "uinput"
          ];
        };
    };
  }
  args
