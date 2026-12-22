{
  flake.modules.nixos.base = {config, ...}: {
    nix.settings = {
      auto-optimise-store = true;
      build-dir = "/nix/var/nix/builds";
      experimental-features = ["flakes" "nix-command" "pipe-operators"];
      trusted-users = ["root" "@wheel"];
    };
    nix.gc = {
      automatic = !config.hm.programs.nh.clean.enable;
      dates = "daily";
      options = "--delete-older-than 3d";
    };
    nix.optimise = {
      automatic = true;
      dates = "daily";
      persistent = true;
    };
    nixpkgs.config.allowUnfree = true;
    documentation.nixos.enable = false;
    nix.channel.enable = false;
  };
}
