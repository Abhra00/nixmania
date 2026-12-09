{
  flake.modules.nixos.theming_launcher-logo = {
    config,
    inputs,
    pkgs,
    ...
  }: let
    colors = config.lib.stylix.extended-palette.colors;

    launcherLogo =
      pkgs.runCommand "NixOS.svg" {nativeBuildInputs = [pkgs.perl];} ''
        perl -0pe '
          s{<metadata>.*?</metadata>}{}s;
          s/#859900/${colors.green500}/gi;
          s/#2aa198/${colors.cyan500}/gi;
          s/#6c71c4/${colors.violet500}/gi;
          s/#cb4b16/${colors.orange500}/gi;
          s/#dc322f/${colors.red500}/gi;
          s/#b58900/${colors.yellow500}/gi;
        ' ${inputs.self}/assets/pictures/logos/NixOS.svg > $out
      '';
  in {
    hm.xdg.dataFile."stylix/NixOS.svg".source = launcherLogo;
  };
}
