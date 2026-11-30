{ lib, mkModule, ... }@args:
let
  enableOptionDescription = "nfs-client";
in
mkModule
  {
    modulePath = [
      "programs"
      "nfs"
      "client"
    ];
    systemModule = {
      options = {
        enable = lib.mkEnableOption enableOptionDescription;
        imports = lib.mkOption {
          type = lib.types.attrsOf (lib.types.submodule {
            options = {
              device = lib.mkOption {
                type = lib.types.str;
              };
              options = {
                nfsvers = lib.mkOption {
                  type = lib.types.nullOr lib.types.str;
                  default = "4.2";
                };
                noauto = lib.mkOption {
                  type = lib.types.bool;
                  default = false;
                };
                "x-systemd.automount" = lib.mkOption {
                  type = lib.types.bool;
                  default = false;
                };
              };
            };
          });
          default = {};
        };
      };
      mkConfig = { cfg }:
        lib.mkIf cfg.enable (
          lib.mkMerge [
            {
              boot.supportedFilesystems = [
                "nfs"
              ];
            }
            (lib.mkIf (cfg.imports != {}) {
              fileSystems = lib.mapAttrs
                (name: value: {
                  inherit (value) device;
                  fsType = "nfs";
                  options = lib.mapAttrsToList
                    (optionName: optionValue:
                      if optionValue == true then
                        optionName
                      else
                        "${optionName}=${toString optionValue}"
                    )
                    (lib.filterAttrs
                      (_: optionValue:
                        optionValue != false
                        &&
                        optionValue != null
                      )
                      value.options
                    )
                    ;
                })
                cfg.imports
                ;
            })
          ]
        );
    };
  }
  args
