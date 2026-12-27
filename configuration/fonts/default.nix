{ pkgs, ... }:
{
  fonts.fontconfig = {
    enable = true;
    defaultFonts = {
      sansSerif = [
        "Inter"
        "Kanit"
      ];
      serif = [
        "Libre Baskerville"
        "Noto Serif"
      ];
      monospace = [
        "Hack Nerd Font Mono"
      ];
      emoji = [
        "Noto Color Emoji"
      ];
    };
  };
  fonts.packages = with pkgs; [
    inter
    oswald
    poppins
    noto-fonts
    nerd-fonts.hack
    kanit-font
    libre-baskerville
    material-symbols
  ];
}
