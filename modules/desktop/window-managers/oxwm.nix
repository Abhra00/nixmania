{
  flake.modules.nixos.window-manager_oxwm = {
    config,
    inputs,
    lib,
    pkgs,
    ...
  }: let
    bind = key: action: {inherit key action;};
    shiftBind = key: action: {
      mods = ["Mod4" "Shift"];
      inherit key action;
    };

    tagBinds = lib.concatMap (i: let
      key = toString (i + 1);
      tag = toString i;
    in [
      (bind key "oxwm.tag.view(${tag})")
      (shiftBind key "oxwm.tag.move_to(${tag})")
    ]) (lib.range 0 8);
  in {
    services.xserver.windowManager.oxwm = {
      enable = true;
      package = inputs.oxwm.packages.${pkgs.stdenv.hostPlatform.system}.default;
    };

    hm = {
      imports = [inputs.oxwm.homeManagerModules.default];

      home.packages = [pkgs.flameshot];

      programs.oxwm = {
        enable = true;
        settings = {
          terminal = "ghostty";
          autostart =
            [
              "${pkgs.fastcompmgr}/bin/fastcompmgr -c -C -r 12 -o 0.5 -l -15 -t -15"
              "flameshot"
            ]
            ++ lib.optional (config.stylix.enable or false)
            "${pkgs.xwallpaper}/bin/xwallpaper --zoom ${config.stylix.image}"
            ++ lib.optional config.services.spice-vdagentd.enable
            "${pkgs.spice-vdagent}/bin/spice-vdagent";

          bar.blocks = [];

          rules = [
            {
              match.class = "mpv";
              floating = true;
            }
            {
              match.class = "flameshot";
              floating = true;
            }
            {
              match.class = "Nautilus";
              floating = true;
            }
            {
              match.class = "zen";
              tag = 2;
            }
          ];

          binds =
            [
              (bind "Return" "oxwm.spawn_terminal()")
              (bind "D" ''oxwm.spawn({ "sh", "-c", "rofi -show drun" })'')
              (bind "S" ''oxwm.spawn({ "sh", "-c", "flameshot gui" })'')
              (bind "Q" "oxwm.client.kill()")
              (bind "B" "oxwm.toggle_bar()")
              (bind "N" "oxwm.layout.cycle()")
              (bind "H" "oxwm.set_master_factor(-5)")
              (bind "L" "oxwm.set_master_factor(5)")
              (bind "J" "oxwm.client.focus_stack(1)")
              (bind "K" "oxwm.client.focus_stack(-1)")
              (shiftBind "J" "oxwm.client.move_stack(1)")
              (shiftBind "K" "oxwm.client.move_stack(-1)")
              (shiftBind "F" "oxwm.client.toggle_fullscreen()")
              (shiftBind "Space" "oxwm.client.toggle_floating()")
              (shiftBind "R" "oxwm.restart()")
              (shiftBind "Q" "oxwm.quit()")
            ]
            ++ tagBinds;
        };
      };
    };
  };
}
