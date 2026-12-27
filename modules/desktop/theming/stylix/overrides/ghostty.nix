{
  flake.modules.nixos.gui_ghostty = {
    config,
    lib,
    ...
  }: let
    cfg = config.stylix.enable or false;
    colors = config.lib.stylix.extended-palette.colors;
    opacity = config.stylix.opacity.terminal;
    monospace = config.stylix.fonts.monospace.name;
    symbols = ["${lib.removeSuffix " NF" monospace} Symbols"];
    size = config.stylix.fonts.sizes.terminal;
  in {
    hm.programs.ghostty.settings = lib.mkIf cfg {
      font-family = [monospace] ++ symbols;
      font-size = size;

      background = colors.bg;
      foreground = colors.fg;
      background-opacity = opacity;
      background-opacity-cells = opacity < 1.0;
      background-blur = opacity < 1.0;

      cursor-color = colors.fg;
      cursor-text = colors.bg;

      selection-background = colors.blue700;
      selection-foreground = colors.fg;

      split-divider-color = colors.base02;

      search-background = colors.yellow500;
      search-foreground = colors.bg;
      search-selected-background = colors.orange500;
      search-selected-foreground = colors.bg;

      palette = [
        "0=${colors.base03}"
        "1=${colors.red500}"
        "2=${colors.green500}"
        "3=${colors.yellow500}"
        "4=${colors.blue500}"
        "5=${colors.magenta500}"
        "6=${colors.cyan500}"
        "7=${colors.base3}"
        "8=${colors.base02}"
        "9=${colors.red300}"
        "10=${colors.green300}"
        "11=${colors.yellow300}"
        "12=${colors.blue300}"
        "13=${colors.magenta300}"
        "14=${colors.cyan300}"
        "15=${colors.base4}"
      ];
    };
  };
}
