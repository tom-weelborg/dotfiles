{ mkStandardModule, pkgs, ... }@args:
mkStandardModule
  {
    modulePath = [
      "programs"
      "gaming"
      "minecraft"
      "client"
      "prism-launcher"
    ];
    enableOptionDescription = "Prism Launcher";
    packageName = "prismlauncher";
  }
  args
