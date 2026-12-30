{ overrideFunction, pkgs, ... }:
{
  modules = {
    programs = {
      browsers = {
        edge = {
          systemModule = {
            enable = overrideFunction true;
          };
        };
      };
      communication = {
        signal = {
          systemModule = {
            enable = overrideFunction true;
          };
        };
      };
      development = {
        direnv = {
          systemModule = {
            enable = overrideFunction true;
          };
        };
        docker = {
          systemModule = {
            enable = overrideFunction true;
          };
        };
        postman = {
          systemModule = {
            enable = overrideFunction true;
          };
        };
        virtualbox = {
          systemModule = {
            enable = overrideFunction false;
          };
        };
      };
      fastfetch = {
        systemModule = {
          enable = overrideFunction true;
        };
      };
      gaming = {
        cowsay = {
          systemModule = {
            enable = overrideFunction true;
          };
        };
        desmume = {
          systemModule = {
            enable = overrideFunction true;
          };
        };
        edopro = {
          systemModule = {
            enable = overrideFunction true;
          };
        };
        fortune = {
          systemModule = {
            enable = overrideFunction true;
          };
        };
        grand-theft-auto-v = {
          systemModule = {
            enable = overrideFunction true;
          };
        };
        sl = {
          systemModule = {
            enable = overrideFunction true;
          };
        };
        steam = {
          systemModule = {
            enable = overrideFunction true;
          };
        };
      };
      input-remapper = {
        systemModule = {
          enable = overrideFunction true;
        };
      };
      keepassxc = {
        systemModule = {
          enable = overrideFunction true;
        };
      };
      media = {
        audacity = {
          systemModule = {
            enable = overrideFunction true;
          };
        };
        imagemagick = {
          systemModule = {
            enable = overrideFunction true;
          };
        };
        pinta = {
          systemModule = {
            enable = overrideFunction true;
          };
        };
        shotcut = {
          systemModule = {
            enable = overrideFunction true;
          };
        };
        spotify = {
          systemModule = {
            enable = overrideFunction true;
          };
        };
        vlc = {
          systemModule = {
            enable = overrideFunction true;
          };
        };
      };
      obsidian = {
        systemModule = {
          enable = overrideFunction true;
        };
      };
      syncthing = {
        systemModule = {
          enable = overrideFunction false;
        };
      };
      ydotool = {
        systemModule = {
          enable = overrideFunction true;
        };
      };
    };
    system = {
      hardware = {
        razer = {
          systemModule = {
            enable = overrideFunction true;
          };
        };
        uinput = {
          systemModule = {
            enable = overrideFunction true;
          };
        };
      };
      xdg = {
        mime = {
          systemModule = {
            enable = overrideFunction true;
            browsers = overrideFunction [
              "firefox.desktop"
              "brave-browser.desktop"
              "microsoft-edge.desktop"
            ];
          };
        };
      };
    };
  };
}
