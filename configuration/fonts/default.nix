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
        "Iosevka Nerd Font"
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
    nerd-fonts.iosevka
    kanit-font
    libre-baskerville
    material-symbols
  ];
}
