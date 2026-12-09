{
  flake.modules.nixos.theming_stylix = {
    config,
    lib,
    inputs,
    ...
  }: let
    math = import "${inputs.self}/lib/math.nix" {inherit lib;};
    hsl = import "${inputs.self}/lib/hsl.nix" {inherit lib math;};
    hsluv = import "${inputs.self}/lib/hsluv.nix" {inherit lib math hsl;};
    stx = config.lib.stylix.colors;
    transparent = config.stylix.opacity.terminal < 1.0;

    tint = 0.05;
    blend = slot: reference: hsluv.mixRGB reference slot tint;
  in {
    lib.stylix.fzf-palette.colors = {
      fg = stx.base05;
      bg =
        if transparent
        then "default"
        else stx.base00;
      "fg+" = blend stx.base07 "E4E4E4";
      "bg+" = blend stx.base02 "303030";
      hl = blend stx.base0B "87AF87";
      "hl+" = blend stx.base0B "AFD7AF";
      info = blend stx.base0B "AFAF87";
      prompt = blend stx.base0D "87AFD7";
      pointer = blend stx.base0E "D7005F";
      marker = blend stx.base0E "D75F87";
      spinner = blend stx.base0B "AFD700";
      header = blend stx.base0C "87AFAF";
      border = blend stx.base03 "5F5F5F";
      label = blend stx.base06 "AFAFAF";
    };
  };
}
