{
  flake.modules.nixos.cli_impala.hm = {
    config,
    lib,
    ...
  }: let
    cfg = config.stylix.targets.impala;
    hex = config.lib.stylix.colors.withHashtag;
  in {
    options.stylix.targets.impala.enable =
      lib.mkEnableOption "theming for impala" // {default = true;};

    config = lib.mkIf (config.stylix.enable && cfg.enable && config.programs.impala.enable) {
      programs.impala.settings.theme = {
        background = hex.base00;
        border = hex.base0D;
        header_color = hex.base0A;
        text_color = hex.base05;
        hidden_color = hex.base03;
        info_color = hex.base0B;
        warning_color = hex.base0A;
        error_color = hex.base08;
      };
    };
  };
}
