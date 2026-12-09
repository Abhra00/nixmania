{
  flake.modules.nixos.theming_stylix = {
    config,
    inputs,
    lib,
    pkgs,
    ...
  }: let
    math = import "${inputs.self}/lib/math.nix" {inherit lib;};
    hsl = import "${inputs.self}/lib/hsl.nix" {inherit lib math;};
    hsluv = import "${inputs.self}/lib/hsluv.nix" {inherit lib math hsl;};

    sourcePalette =
      (import ./palettes/_palette.nix {
        self = inputs.self;
        inherit lib;
      }).Palette;
    vibrancyConfig = config.theming.vibrancy;

    applyVibrancy = names: colors:
      colors
      // lib.optionalAttrs vibrancyConfig.enable
      (lib.genAttrs names (n: "#${hsluv.brighten colors.${n} vibrancyConfig.amount}"));

    vibrancyTargets = map (s: "base0${s}") ["5" "6" "7" "8" "9" "A" "B" "C" "D" "E" "F"];
  in {
    imports = [inputs.stylix.nixosModules.stylix];

    options.theming.vibrancy = {
      enable = lib.mkEnableOption "vibrancy for accent colors" // {default = true;};
      amount = lib.mkOption {
        type = lib.types.numbers.between 0 1;
        default = 0.3;
        description = "How far accent colors are moved toward white.";
      };
    };

    config.lib.theming = {inherit sourcePalette applyVibrancy;};

    config.stylix = {
      enable = true;
      autoEnable = false;
      overlays.enable = true;
      polarity = "dark";
      base16Scheme =
        applyVibrancy vibrancyTargets sourcePalette
        // lib.optionalAttrs vibrancyConfig.enable {
          scheme = "${sourcePalette.scheme} Vivid";
          slug = "${sourcePalette.slug}-vivid";
        };
      image = "${inputs.self}/assets/pictures/Wallpapers/Wallpaper.png";

      cursor = {
        name = "Bibata-Modern-Ice";
        package = pkgs.bibata-cursors;
        size = 22;
      };

      icons = {
        enable = true;
        package = pkgs.papirus-icon-theme;
        dark = "Papirus-Dark";
        light = "Papirus";
      };

      opacity = {
        applications = 1.0;
        desktop = 1.0;
        popups = 1.0;
        terminal = 1.0;
      };
    };
  };
}
