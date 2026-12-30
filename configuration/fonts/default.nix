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
        "JetBrainsMono Nerd Font Mono"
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
    nerd-fonts.jetbrains-mono
    kanit-font
    libre-baskerville
    material-symbols
  ];
}
