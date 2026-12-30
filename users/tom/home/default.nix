{ config, lib, pkgs, ... }@args:
{
  options = import ../options.nix args;

  configFunction = username: {
    modules = {
      programs = {
        browsers = {
          brave = {
            homeManagerModule = {
              ${username} = {
                enable = true;
                extraExtensions = [
                  "bhlhnicpbhignbdhedgjhgdocnmhomnp" # ColorZilla
                  "mmioliijnhnoblpgimnlajmefafdfilb" # Shazam: Find song names from your browser
                ];
              };
            };
          };
          firefox = {
            homeManagerModule = {
              ${username} = {
                enable = true;
              };
            };
          };
        };
        communication = {
          discord = {
            userModule = {
              ${username} = {
                enable = true;
              };
            };
          };
        };
        cryptography = {
          age = {
            userModule = {
              ${username} = {
                enable = true;
              };
            };
          };
          sops = {
            userModule = {
              ${username} = {
                enable = true;
              };
            };
          };
          ssh-to-age = {
            userModule = {
              ${username} = {
                enable = true;
              };
            };
          };
        };
        development = {
          docker = {
            userModule = {
              ${username} = {
                enable = true;
              };
            };
          };
          git = {
            homeManagerModule = {
              ${username} = {
                enable = true;
                name = "Tom Weelborg";
                email = "135610355+tom-weelborg@users.noreply.github.com";
              };
            };
          };
          jetbrains = {
            intellij = {
              homeManagerModule = {
                ${username} = {
                  enable = true;
                };
              };
            };
          };
          tokei = {
            userModule = {
              ${username} = {
                enable = true;
              };
            };
          };
          virtualbox = {
            userModule = {
              ${username} = {
                enable = true;
              };
            };
          };
          vscodium = {
            homeManagerModule = {
              ${username} = {
                enable = true;
                extensionProfiles = {
                  angular = true;
                  bootstrap = true;
                  docker = true;
                  git = true;
                  github = true;
                  gitlab = true;
                  html = true;
                  http = true;
                  java = true;
                  javascript = true;
                  latex = true;
                  markdown = true;
                  nix = true;
                  php = true;
                  python = true;
                  rust = true;
                  slidev = true;
                  svelte = true;
                  tailwind = true;
                  typescript = true;
                  vue = true;
                  xml = true;
                };
              };
            };
          };
        };
        gaming = {
          faugus-launcher = {
            userModule = {
              ${username} = {
                enable = true;
              };
            };
          };
          mgba = {
            userModule = {
              ${username} = {
                enable = true;
              };
            };
          };
          minecraft = {
            client = {
              prism-launcher = {
                userModule = {
                  ${username} = {
                    enable = true;
                  };
                };
              };
            };
          };
        };
        media = {
          makemkv = {
            userModule = {
              ${username} = {
                enable = true;
                tokenPath = config.sops.secrets.makemkv-token.path;
              };
            };
          };
          obs = {
            homeManagerModule = {
              ${username} = {
                enable = true;
              };
            };
          };
        };
        xremap = {
          homeManagerModule = {
            ${username} = {
              enable = true;
              config = {
                keymap = [
                  {
                    name = "M1 - Autoclicker";
                    remap = {
                      KEY_F13 = {
                        launch = [
                          "${pkgs.writeShellScript "autoclicker-toggle" ''
                            PIDFILE="/tmp/autoclicker.pid"

                            if [ -f "$PIDFILE" ]; then
                              kill "$(cat "$PIDFILE")" 2>/dev/null || true
                              rm -f "$PIDFILE"
                            else
                              ${pkgs.coreutils}/bin/nohup \
                                ${pkgs.writeShellScript "autoclicker" ''
                                  while true; do
                                    ${pkgs.ydotool}/bin/ydotool click 0xC0
                                    ${pkgs.coreutils}/bin/sleep 0.001
                                  done
                                ''} >/dev/null 2>&1 &
                              echo $! > "$PIDFILE"
                            fi
                          ''}"
                        ];
                      };
                    };
                  }
                  {
                    name = "M5 - F3+A";
                    remap = {
                      KEY_F17 = {
                        launch = [
                          "${pkgs.writeShellScript "f3-a" ''
                            ${pkgs.ydotool}/bin/ydotool key 61:1 30:1 30:0 61:0
                          ''}"
                        ];
                      };
                    };
                  }
                ];
              };
            };
          };
        };
        ydotool = {
          userModule = {
            ${username} = {
              enable = true;
            };
          };
        };
      };
      system = {
        desktop-environments = {
          gnome = {
            homeManagerModule = {
              ${username} = {
                enable = true;
                favoriteApps = [
                  "microsoft-edge.desktop"
                  "firefox.desktop"
                  "brave-browser.desktop"
                  "org.gnome.Nautilus.desktop"
                  "org.keepassxc.KeePassXC.desktop"
                  "pinta.desktop"
                  "com.obsproject.Studio.desktop"
                  "org.audacityteam.Audacity.desktop"
                  "org.shotcut.Shotcut.desktop"
                  "md.obsidian.Obsidian.desktop"
                  "intellij-idea.desktop"
                  "codium.desktop"
                  "spotify.desktop"
                  "discord.desktop"
                  "steam.desktop"
                  "io.github.Faugus.faugus-launcher.desktop"
                  "org.prismlauncher.PrismLauncher.desktop"
                  "io.github.edo9300.EDOPro.desktop"
                ];
                gnomeExtensions = with pkgs.gnomeExtensions; [
                  arcmenu
                  dash-to-panel
                ];
              };
            };
          };
        };
        hardware = {
          razer = {
            userModule = {
              ${username} = {
                enable = true;
              };
            };
          };
          uinput = {
            userModule = {
              ${username} = {
                enable = true;
              };
            };
          };
        };
        home-manager = {
          homeManagerModule = {
            ${username} = {
              enable = true;
            };
          };
        };
        sops-config = {
          userModule = {
            ${username} = {
              enable = true;
              secrets = {
                makemkv-token = {
                  sopsFile = ../secrets.yaml;
                };
              };
            };
          };
        };
      };
    };
  };
}
