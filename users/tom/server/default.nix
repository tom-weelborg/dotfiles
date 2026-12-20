{ config, lib, pkgs, ... }@args:
{
  options = import ../options.nix args;

  configFunction = username: {
    modules = {
      programs = {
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
        };
      };
      system = {
        home-manager = {
          homeManagerModule = {
            ${username} = {
              enable = true;
            };
          };
        };
      };
    };
  };
}
