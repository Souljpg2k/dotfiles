{
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting
    '';
    shellAliases = {
      dot = "cd ~/dotfiles";
      pkg = "vim ~/dotfiles/home/pkgs/default.nix";
      nrs = "sudo nixos-rebuild switch --flake ~/dotfiles#nixos";
      ncg = "sudo nix-collect-garbage -d";
    };
    functions.fish_prompt = ''
      set_color green
      echo -n "$USER@"(prompt_hostname)
      set_color blue
      echo -n " "(prompt_pwd)
      set_color white
      echo -n " \$ "
      set_color normal
    '';
  };
}
