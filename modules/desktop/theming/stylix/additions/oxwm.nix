{
  flake.modules.nixos.window-manager_oxwm.hm = {
    config,
    lib,
    ...
  }: let
    cfg = config.stylix.targets.oxwm;
    stx = config.lib.stylix.colors;
    fonts = config.stylix.fonts;
  in {
    options.stylix.targets.oxwm.enable =
      lib.mkEnableOption "theming for oxwm" // {default = true;};

    config = lib.mkIf (config.stylix.enable && cfg.enable && config.programs.oxwm.enable) {
      programs.oxwm.settings = {
        bar = {
          font = "${fonts.monospace.name} ${toString fonts.sizes.desktop}";
          unoccupiedScheme = [stx.base04 stx.base00 stx.base01];
          occupiedScheme = [stx.base05 stx.base00 stx.base0D];
          selectedScheme = [stx.base0D stx.base01 stx.base0E];
          urgentScheme = [stx.base08 stx.base00 stx.base08];

          blocks = [
            {
              kind = "shell";
              format = "Leaked IP: {}";
              command = "ip -4 -o addr show scope global | grep -o 'inet [0-9.]*' | cut -d' ' -f2 | head -1";
              interval = 30;
              color = stx.base0C;
            }
            {
              kind = "ram";
              format = "Hot Loads: {used}/{total}G";
              interval = 5;
              color = stx.base0A;
            }
            {
              kind = "shell";
              format = "Penger Folder: {}";
              command = "df -h --output=pcent / | tail -1 | tr -d ' '";
              interval = 60;
              color = stx.base0E;
            }
            {
              kind = "datetime";
              format = "{}";
              date_format = "%a %d %b %H:%M";
              interval = 60;
              color = stx.base0D;
            }
          ];
        };

        border = {
          focusedColor = stx.base0D;
          unfocusedColor = stx.base02;
        };

        extraConfig = ''
          oxwm.bar.set_blocks({ oxwm.bar.block.systray() })
        '';
      };
    };
  };
}
