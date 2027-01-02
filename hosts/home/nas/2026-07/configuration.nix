{ config, pkgs, ... }:
let
  authorizedSshKeys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPVKaWEUtl0aXRSDalYuPlJroe+KqQM1BCaUXhpxp/1j nas-login"
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIK8y2v3JYqacZn6nySkaksP1YYIG+4zk3NuwaK2+faJs nas-login"
  ];

  userUid = 0;
  userGid = 0;
in
{
  networking.firewall.allowedTCPPorts = [
    25565
    25566
  ];

  systemd = {
    network = {
      enable = true;

      networks = {
        "lan" = {
          matchConfig = {
            Name = "enp5s0";
          };

          address = [
            "192.168.178.94/24"
          ];

          routes = [
            { Gateway = "192.168.178.1"; }
          ];

          dns = [
            "192.168.178.1"
          ];
        };
      };
    };

    services = {
      zfs-mount = {
        enable = false;
      };
    };
  };


  boot.initrd = {
    availableKernelModules = [
      "igc"
    ];

    systemd = {
      network = {
        enable = true;

        networks = {
          "lan" = {
            matchConfig = {
              Name = "enp5s0";
            };

            address = [
              "192.168.178.94/24"
            ];

            routes = [
              { Gateway = "192.168.178.1"; }
            ];
          };
        };
      };
    };

    network = {
      enable = true;

      ssh = {
        enable = true;

        authorizedKeys = authorizedSshKeys;

        hostKeys = [
          /boot/initrd-ssh-host-key
        ];

        port = 2222;

        extraConfig = ''
          ForceCommand /bin/systemctl default
        '';
      };
    };
  };

  sops.secrets = {
    access-tokens = {
      sopsFile = ../../../../secrets.yaml;
    };
    zdata-keyfile = {
      sopsFile = ./zdata-keyfile.json;
      format = "binary";

      path = import ./zdata-keyfile-path.nix;

      owner = "root";
      group = "root";
      mode = "0400";
    };
  };

  users.users.tom.openssh.authorizedKeys.keys = authorizedSshKeys;

  userConfig = {
    tom = "server";
  };

  modules = {
    programs = {
      caddy = {
        systemModule = {
          enable = true;
          openFirewall = true;
          virtualHosts = {
            "weelb.org" = {
              extraConfig = ''
                rewrite * /weelb.org{uri}
                reverse_proxy https://tom-weelborg.github.io {
                  header_up Host tom-weelborg.github.io
                }
              '';
            };
            "media.weelb.org" = {
              extraConfig = ''
                reverse_proxy 127.0.0.1:8096
              '';
            };
          };
        };
      };
      development = {
        docker = {
          systemModule = {
            enable = true;
          };
        };
        git = {
          systemModule = {
            enable = true;
            name = "Tom Weelborg";
            email = "135610355+tom-weelborg@users.noreply.github.com";
          };
        };
      };
      fastfetch = {
        systemModule = {
          enable = true;
        };
      };
      media = {
        jellyfin = {
          server = {
            systemModule = {
              enable = true;
              openFirewall = true;
              hardwareAcceleration = {
                type = "qsv";
                device = "/dev/dri/renderD128";
                requiredGraphicsPackages = [
                  pkgs.intel-compute-runtime
                  pkgs.intel-media-driver
                  pkgs.vpl-gpu-rt
                ];
              };
            };
          };
        };
      };
      nfs = {
        server = {
          systemModule = {
            enable = true;
            enableV3 = true;
            openFirewall = true;
            exports = {
              "/export/games" = {
                "192.168.178.0/24" = {
                  rw = true;
                  no_subtree_check = true;
                  all_squash = true;
                  anonuid = userUid;
                  anongid = userGid;
                };
              };
              "/export/jellyfin" = {
                "192.168.178.0/24" = {
                  rw = true;
                  no_subtree_check = true;
                  all_squash = true;
                  anonuid = config.modules.programs.media.jellyfin.server.systemModule.user.uid;
                  anongid = config.modules.programs.media.jellyfin.server.systemModule.group.gid;
                };
              };
              "/export/users/tom" = {
                "192.168.178.0/24" = {
                  rw = true;
                  no_subtree_check = true;
                  all_squash = true;
                  anonuid = config.users.users.tom.uid;
                  anongid = config.users.groups.tom.gid;
                };
              };
            };
            lockdPort = 4001;
            mountdPort = 4002;
            statdPort = 4000;
          };
        };
      };
      openssh = {
        server = {
          systemModule = {
            enable = true;
            openFirewall = true;
          };
        };
      };
      ssh = {
        systemModule = {
          startAgent = true;
          keys = [
            {
              host = "github.com";
              identityFileName = "github";
            }
          ];
        };
      };
    };
    system = {
      kernel = {
        systemModule = {
          packages = pkgs.linuxPackages;
        };
      };
      networking = {
        systemModule = {
          hostId = "a435d329";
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
      sops-config = {
        systemModule = {
          keyFile = "/var/lib/sops-nix/key.txt";
          sshKeyPaths = [
            "/home/tom/.ssh/github"
          ];
          generateKey = true;
        };
      };
      system = {
        systemModule = {
          stateVersion = "26.05";
        };
      };
    };
  };

  imports = [
    ./hardware-configuration.nix
  ];
}
