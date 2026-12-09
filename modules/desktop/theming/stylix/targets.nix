{
  flake.modules.nixos.theming_targets = {
    config,
    lib,
    ...
  }: let
    on = names: lib.genAttrs names (_: {enable = true;});
  in {
    stylix.targets = on [
      "console"
      "delta"
      "font-packages"
      "fontconfig"
      "gtk"
      "lightdm"
      "nixos-icons"
      "plymouth"
      "tide"
      "tridactyl"
    ];

    hm.stylix.targets = lib.mkMerge [
      (on [
        "bat"
        "btop"
        "cava"
        "drift"
        "eog"
        "font-packages"
        "fontconfig"
        "gdu"
        "gnome"
        "gtk"
        "lazygit"
        "mpv"
        "nixos-icons"
        "vivid"
        "x11"
        "yazi"
        "zathura"
        "zen-browser"
      ])
      {
        cava.rainbow.enable = true;
        vivid.colors.enable = true;

        rofi.enable = config.hm.programs.rofi.enable;
        dunst.enable = config.hm.services.dunst.enable;
        yazi = {
          boldDirectory = true;
          colors.enable = true;
        };
        zen-browser.profileNames = ["default"];
      }
    ];
  };
}
