{
  programs.starship = {
    enable = true;
    settings = {
      format = "$directory$git_branch $character";
      add_newline = false;
      package = {
        disabled = true;
      };
      directory = {
        style = "bg:255 fg:240";
        truncation_length = 2;
        truncation_symbol = ".../";
        format = "[](bold fg:255)[$path]($style)[](bold fg:255)";
      };
      git_branch = {
        style = "bg: 252";
        symbol = "󰘬";
        truncation_length = 12;
        format = " 󰜥 [](bold fg:252)[$symbol $branch](fg:235 bg:252)[ ](bold fg:252)";
      };
      character = {
        success_symbol = "[\\$](bold green)";
        error_symbol = "[](bold red)";
      };
    };
  };
}
