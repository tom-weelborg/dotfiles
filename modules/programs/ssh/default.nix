{ lib, mkModule, ... }@args:
mkModule
  {
    modulePath = [
      "programs"
      "ssh"
    ];
    systemModule = {
      options = {
        startAgent = lib.mkEnableOption "ssh-agent";
        hosts = lib.mkOption {
          type = lib.types.listOf (lib.types.submodule {
            options = {
              name = lib.mkOption {
                type = lib.types.str;
              };
              hostname = lib.mkOption {
                type = lib.types.str;
              };
              port = lib.mkOption {
                type = lib.types.int;
                default = 22;
              };
              user = lib.mkOption {
                type = lib.types.str;
                default = "root";
              };
            };
          });
          default = [];
        };
        keys = lib.mkOption {
          type = lib.types.listOf (lib.types.submodule ({ config, ... }: {
            options = {
              host = lib.mkOption {
                type = lib.types.str;
              };
              hostname = lib.mkOption {
                type = lib.types.str;
                default = config.host;
              };
              user = lib.mkOption {
                type = lib.types.str;
                default = "git";
              };
              identityFileDirectory = lib.mkOption {
                type = lib.types.str;
                default = "~/.ssh";
              };
              identityFileName = lib.mkOption {
                type = lib.types.str;
              };
              identitiesOnly = lib.mkOption {
                type = lib.types.enum [
                  "yes"
                  "no"
                ];
                default = "yes";
              };
              addKeysToAgent = lib.mkOption {
                type = lib.types.enum [
                  "yes"
                  "no"
                ];
                default = "yes";
              };
            };
          }));
          default = [];
        };
      };
      mkConfig = { cfg }:
        let
          mapHosts = hosts:
            builtins.foldl'
              (acc: elem: acc + "\n\n" + elem)
              ""
              (builtins.map
                (host: ''
                  Host ${host.name}
                    Hostname ${host.hostname}
                    Port ${toString host.port}
                    User ${host.user}
                '')
                hosts
              );

          mapKeys = keys:
            builtins.foldl'
              (acc: elem: acc + "\n\n" + elem)
              ""
              (builtins.map
                (key: ''
                  Host ${key.host}
                    Hostname ${key.hostname}
                    User ${key.user}
                    IdentityFile ${key.identityFileDirectory}/${key.identityFileName}
                    IdentitiesOnly ${key.identitiesOnly}
                    AddKeysToAgent ${key.addKeysToAgent}
                '')
                keys
              );
        in
        {
          programs.ssh = {
            startAgent = cfg.startAgent;
            extraConfig =
              mapHosts cfg.hosts
              + "\n\n\n" +
              mapKeys cfg.keys
            ;
          };
        };
    };
  }
  args
