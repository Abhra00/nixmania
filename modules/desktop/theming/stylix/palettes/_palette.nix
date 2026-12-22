{
  self,
  lib,
  ...
}: let
  math = import "${self}/lib/math.nix" {inherit lib;};
  hsl = import "${self}/lib/hsl.nix" {inherit lib math;};
  inherit (hsl) hslToHex;
in rec {
  Palette = SolarizedKyoto;
  SolarizedKyoto = {
    slug = "solarized-kyoto";
    scheme = "Solarized Kyoto";
    author = "bugs";

    base00 = hslToHex 199.09 78.57 5.49;
    base01 = hslToHex 199.09 74 11.3;
    base02 = hslToHex 199.09 62 18;
    base03 = hslToHex 199.09 49 29;
    base04 = hslToHex 199.09 40 42;
    base05 = hslToHex 186 8 55;
    base06 = hslToHex 186 11.5 67.5;
    base07 = hslToHex 186 17 77.5;
    base08 = hslToHex 1 71 52;
    base09 = hslToHex 18 80 44;
    base0A = hslToHex 45 100 35;
    base0B = hslToHex 68 100 30;
    base0C = hslToHex 175 59 40;
    base0D = hslToHex 205 69 49;
    base0E = hslToHex 331 64 52;
    base0F = hslToHex 237 43 60;
  };
}
