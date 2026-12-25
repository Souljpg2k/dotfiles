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
    };
    functions.fish_prompt = ''
      echo (set_color blue)(prompt_pwd)(set_color white)" \$ "(set_color normal)
    '';
  };
}
