{ config, overrideFunction, pkgs, ... }:
let
  username = "tom";
in
{
  sops.secrets.access-tokens = {
    sopsFile = ../../../../secrets.yaml;
  };

  userConfig = {
    ${username} = "home";
  };

  modules = {
    programs = {
      nfs = {
        client = {
          systemModule = {
            enable = true;
            imports = {
              "/mnt/nas-data/users/tom" = {
                device = "192.168.178.94:/export/users/tom";
                options = {
                  noauto = true;
                  "x-systemd.automount" = true;
                };
              };
              "/mnt/nas-data/jellyfin" = {
                device = "192.168.178.94:/export/jellyfin";
                options = {
                  noauto = true;
                  "x-systemd.automount" = true;
                };
              };
            };
          };
        };
      };
      ssh = {
        systemModule = {
          hosts = [
            {
              name = "nas";
              hostname = "192.168.178.94";
              user = username;
            }
          ];
        };
      };
    };
    system = {
      audio = {
        systemModule = {
          pipewire = {
            enable = true;
          };
          rtkit = {
            enable = true;
          };
        };
      };
      desktop-environments = {
        gnome = {
          systemModule = {
            enable = true;
          };
        };
      };
      home-manager = {
        systemModule = {
          enable = true;
        };
      };
      nix = {
        systemModule = {
          access-tokens-path = config.sops.secrets.access-tokens.path;
          gc = {
            automatic = true;
          };
        };
      };
      printing = {
        systemModule = {
          enable = true;
        };
      };
      sops-config = {
        systemModule = {
          keyFile = "/var/lib/sops-nix/key.txt";
          sshKeyPaths = [
            "/etc/ssh/ssh_host_ed25519_key"
          ];
          generateKey = true;
        };
      };
      system = {
        systemModule = {
          stateVersion = "26.11";
        };
      };
    };
  };

  imports = [
    ./hardware-configuration.nix
    ../../../../specialisations/home.nix
  ];
}
