{
  flake.modules.nixos.cli_devenv = {
    #  WARN: devenv fails to build on nixos-unstable, because nixComponents_git
    #  is Nix 2.35 built against libgit2 2.0. Fixed on nixpkgs master by
    #  https://github.com/NixOS/nixpkgs/pull/607650
    #  Remove this overlay once that PR reaches nixos-unstable.
    nixpkgs.overlays = [
      (_final: prev: {
        devenv = prev.devenv.override {
          nixVersions =
            prev.nixVersions
            // {
              nixComponents_git = prev.nixVersions.nixComponents_2_35;
            };
        };
      })
    ];

    nix.settings = {
      extra-substituters = ["https://devenv.cachix.org"];
      extra-trusted-public-keys = ["devenv.cachix.org-1:w1cLUi8dv3hnoSPGAuibQv+f9TZLr6cv/Hm9XgU50cw="];
    };

    hm.programs.devenv = {
      enable = true;
    };
  };
}
