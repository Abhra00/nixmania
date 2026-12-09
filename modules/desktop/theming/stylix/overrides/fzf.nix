{
  flake.modules.nixos.cli_fzf = {
    config,
    lib,
    ...
  }: let
    cfg = config.stylix.enable or false;
    palette = config.lib.stylix.fzf-palette.colors;
    toFzf = c:
      if c == "default"
      then "-1"
      else "#${lib.removePrefix "#" c}";
  in {
    hm.programs.fzf.colors = lib.mkIf cfg (lib.mapAttrs (_: toFzf) palette);
  };
}
