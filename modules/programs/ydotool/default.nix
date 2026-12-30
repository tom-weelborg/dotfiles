{ config, lib, mkModule, ... }@args:
let
  enableOptionDescription = "ydotool";
in
mkModule
  {
    modulePath = [
      "programs"
      "ydotool"
    ];
    systemModule = {
      options = {
        enable = lib.mkEnableOption enableOptionDescription;
      };
      mkConfig = { cfg }:
        lib.mkIf cfg.enable
        {
          programs.ydotool = {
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
            config.programs.ydotool.group
          ];
        };
    };
  }
  args
