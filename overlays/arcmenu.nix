final: prev: {
  gnomeExtensions = prev.gnomeExtensions // {
    arcmenu = prev.gnomeExtensions.arcmenu.overrideAttrs (old: rec {
      version = "70.0";

      src = prev.fetchFromGitLab {
        owner = "arcmenu";
        repo = "ArcMenu";
        rev = "v${version}";
        hash = "sha256-ir+N1SaR8g+b4CUW0VcTE3PLd7aUGz2coCDqgtZVT/A=";
      };
    });
  };
}
