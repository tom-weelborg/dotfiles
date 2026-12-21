{ config, overrideFunction, pkgs, userModules, ... }@inputs:
let
  username = "tom";
in
{
  sops.secrets.access-tokens = {
    sopsFile = ../../../../secrets.yaml;
  };

  userConfig = {
    ${username} = "work";
  };

  modules = {
    programs = {
      nfs = {
        client = {
          systemModule = {
            enable = true;
            imports = {
              "/mnt/nas-data/documents" = {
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
      shells = {
        bash = {
          systemModule = {
            enable = true;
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
      vpn = {
        openvpn = {
          systemModule = {
            vpnDir = "/home/${username}/vpn";
          };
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
          keyFile = "/home/${username}/.config/sops/age/keys.txt";
        };
      };
    };
  };

  imports = [
    ./hardware-configuration.nix
    ../../../../specialisations/work.nix
  ];
}
