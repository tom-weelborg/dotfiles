{ lib, mkModule, ... }@args:
let
  enableOptionDescription = "nfs-server";
in
mkModule
  {
    modulePath = [
      "programs"
      "nfs"
      "server"
    ];
    systemModule = {
      options = {
        enable = lib.mkEnableOption enableOptionDescription;
        enableV3 = lib.mkEnableOption (enableOptionDescription + "-v3");
        openFirewall = lib.mkOption {
          type = lib.types.bool;
          default = false;
        };
        exports = lib.mkOption {
          type = lib.types.either
            lib.types.lines
            (lib.types.attrsOf (lib.types.attrsOf (lib.types.submodule {
              options = {
                all_squash = lib.mkOption {
                  type = lib.types.bool;
                  default = false;
                };
                anongid = lib.mkOption {
                  type = lib.types.nullOr lib.types.int;
                  default = null;
                };
                anonuid = lib.mkOption {
                  type = lib.types.nullOr lib.types.int;
                  default = null;
                };
                no_subtree_check = lib.mkOption {
                  type = lib.types.bool;
                  default = false;
                };
                rw = lib.mkOption {
                  type = lib.types.bool;
                  default = false;
                };
              };
            })))
            ;
          default = "";
        };
        lockdPort = lib.mkOption {
          type = lib.types.nullOr lib.types.port;
          default = null;
        };
        mountdPort = lib.mkOption {
          type = lib.types.nullOr lib.types.port;
          default = null;
        };
        statdPort = lib.mkOption {
          type = lib.types.nullOr lib.types.port;
          default = null;
        };
      };
      mkConfig = { cfg }:
        let
          transformExports = exports:
            builtins.mapAttrs
              (_: exportTargetConfig:
                builtins.mapAttrs
                  (_: exportConfig:
                    lib.mapAttrsToList
                      (configParameterName: configParameterValue:
                        if configParameterValue == true then
                          configParameterName
                        else
                          "${configParameterName}=${toString configParameterValue}"
                      )
                      (lib.filterAttrs
                        (_: configParameterValue:
                          configParameterValue != false
                          &&
                          configParameterValue != null
                        )
                        exportConfig
                      )
                  )
                  exportTargetConfig
              )
              exports
            ;

          exports =
            if builtins.isString cfg.exports then
              cfg.exports
            else
              transformExports cfg.exports
            ;

          defaultNfsPort = 2049;
          rpcbindPort = 111;

          portsFromConfig =
            [
              defaultNfsPort
            ]
            ++
            lib.optionals cfg.enableV3 [
              rpcbindPort
              cfg.lockdPort
              cfg.mountdPort
              cfg.statdPort
            ]
            ;

          ports = builtins.filter (port: port != null) portsFromConfig;
        in
        lib.mkIf cfg.enable (
          lib.mkMerge [
            {
              services.nfs.server = {
                enable = true;
                exports = exports;
                lockdPort = cfg.lockdPort;
                mountdPort = cfg.mountdPort;
                statdPort = cfg.statdPort;
              };
            }
            (lib.mkIf cfg.openFirewall {
              networking.firewall = {
                allowedTCPPorts = ports;

                allowedUDPPorts = ports;
              };
            })
          ]
        );
    };
  }
  args
