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
    violet = stx.base0F;
    command = hsluv.saturate (hsluv.rotateHue (hsluv.darken stx.base0D 0.2286) 13.4) 0.0656;
    param = hsluv.saturate (hsluv.rotateHue (hsluv.lighten stx.base0D 0.2775) (-3.49)) 0.0656;
    white = hsluv.lighten stx.base07 0.6;
  in {
    lib.stylix.fish-palette.colors = {
      syntax = {
        inherit command param;
        keyword = stx.base0E;
        quote = stx.base0B;
        redirection = stx.base0C;
        end = stx.base09;
        error = stx.base08;
        operator = stx.base0A;
        escape = stx.base0C;
        comment = stx.base04;
        autosuggestion = white;
        valid_path = param;
        option = param;
      };

      prompt = {
        cwd = stx.base0B;
        cwd_root = stx.base08;
        user = stx.base0B;
        host = stx.base0D;
        host_remote = stx.base0A;
        status = stx.base08;
      };

      selection = {
        fg = white;
        bg = stx.base03;
      };

      search_match = {
        fg = stx.base0A;
        bg = stx.base02;
      };

      match.bg = stx.base03;

      pager = {
        progress = {
          fg = stx.base00;
          bg = stx.base0C;
        };
        prefix = command;
        completion = stx.base05;
        description = violet;
        selected = {
          bg = stx.base02;
          prefix = param;
          completion = white;
          description = violet;
        };
        secondary = {
          prefix = command;
          completion = stx.base05;
          description = violet;
        };
      };
    };
  };
}
