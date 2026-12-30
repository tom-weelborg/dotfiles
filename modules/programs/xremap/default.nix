{ lib, mkModule, ... }@args:
let
  enableOptionDescription = "Xremap";

  config = {
    keymap = lib.mkOption {
      type = lib.types.listOf (lib.types.submodule {
        options = {
          name = lib.mkOption {
            type = lib.types.str;
          };
          remap = lib.mkOption {
            type = lib.types.attrs;
          };
        };
      });
      default = [];
    };
    modmap = lib.mkOption {
      type = lib.types.listOf (lib.types.submodule {
        options = {
          name = lib.mkOption {
            type = lib.types.str;
          };
          remap = lib.mkOption {
            type = lib.types.attrs;
          };
        };
      });
      default = [];
    };
  };
in
mkModule
  {
    modulePath = [
      "programs"
      "xremap"
    ];
    systemModule = {
      options = {
        enable = lib.mkEnableOption enableOptionDescription;
        config = config;
      };
      mkConfig = { cfg }:
        lib.mkIf cfg.enable
        {
          services.xremap = {
            enable = true;

            config = cfg.config;
          };
        };
    };
    userModule = {
      options = {
        enable = lib.mkEnableOption enableOptionDescription;
        config = config;
      };
      mkConfig = { cfg, username }:
        lib.mkIf cfg.enable
        {
          services.xremap = {
            enable = true;
            userName = username;

            config = cfg.config;
          };
        };
    };
    homeManagerModule = {
      options = {
        enable = lib.mkEnableOption enableOptionDescription;
        config = config;
      };
      mkConfig = { cfg, username }: { ... }@homeManagerArgs:
        lib.mkIf cfg.enable
        {
          services.xremap = {
            enable = true;

            config = cfg.config;
          };
        };
    };
  }
  args
