{
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting
    '';
    shellAliases = {
      py = "python";
      dot = "cd ~/dotfiles";
      pkg = "vim ~/dotfiles/home/pkgs/default.nix";
      nrs = "sudo nixos-rebuild switch --flake ~/dotfiles#nixos";
    };
  };
}
