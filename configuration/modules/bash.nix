{
  programs.bash = {
    enable = true;
    shellAliases = {
      dot = "cd ~/dotfiles";
      pkg = "nvim ~/dotfiles/home/pkgs/default.nix";
      nrs = "sudo nixos-rebuild switch --flake ~/dotfiles#nixos";
    };
  };
}
