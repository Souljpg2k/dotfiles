{
  programs.foot = {
    enable = true;
    settings = {
      main = {
        shell = "fish";
        font = "JetBrainsMono Nerd Font Mono:size=12";
        pad = "25x25";
        selection-target = "clipboard";
      };
      bell.system = false;
      cursor.style = "block";
      colors-dark = {
        alpha = 0.8;
        foreground = "c9d1d9";
        background = "0d1117";
        cursor = "c9d1d9 79c0ff";
        selection-foreground = "c9d1d9";
        selection-background = "353a41";

        regular0 = "484f58";
        regular1 = "ff7b72";
        regular2 = "58a6ff";
        regular3 = "d29922";
        regular4 = "58a6ff";
        regular5 = "bc8cff";
        regular6 = "39c5cf";
        regular7 = "b1bac4";

        bright0 = "6e7681";
        bright1 = "ffa198";
        bright2 = "79c0ff";
        bright3 = "e3b341";
        bright4 = "79c0ff";
        bright5 = "bc8cff";
        bright6 = "39c5cf";
        bright7 = "b1bac4";
      };
    };
  };
}
