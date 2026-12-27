{ mkStandardModule, pkgs, ... }@args:
mkStandardModule
  {
    modulePath = [
      "programs"
      "gaming"
      "faugus-launcher"
    ];
    enableOptionDescription = "Faugus Launcher";
    packageName = "faugus-launcher";
  }
  args
