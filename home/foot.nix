{
  programs.foot = {
    enable = true;
    settings = {
      main = {
        shell = "fish";
        font = "Iosevka Nerd Font:size=14";
        pad = "25x25";
        selection-target = "clipboard";
      };
      bell = {
        system = false;
      };
      cursor = {
        style = "block";
      };
      colors-dark = {
        alpha = 1.0;
        foreground = "e4e4ef";
        background = "181818";
        cursor = "181818 ffdd33";
        selection-foreground = "e4e4ef";
        selection-background = "484848";

        regular0 = "181818";
        regular1 = "f43841";
        regular2 = "73c936";
        regular3 = "ffdd33";
        regular4 = "96a6c8";
        regular5 = "9e95c7";
        regular6 = "95a99f";
        regular7 = "e4e4e4";

        bright0 = "52494e";
        bright1 = "ff4f58";
        bright2 = "73c936";
        bright3 = "ffdd33";
        bright4 = "96a6c8";
        bright5 = "afafd7";
        bright6 = "95a99f";
        bright7 = "f5f5f5";
      };
    };
  };
}
