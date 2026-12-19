{
  programs.bash = {
    enable = true;
    shellAliases = {
      dot = "cd ~/dotfiles";
      pkg = "nvim ~/dotfiles/home/pkgs/default.nix";
      nrs = "sudo nixos-rebuild switch --flake ~/dotfiles#nixos";
      ncg = "sudo nix-collect-garbage -d";
    };
    loginShellInit = ''
      if [ -z "$WAYLAND_DISPLAY" ] && [ "$XDG_VTNR" = 1 ]; then
          exec start-hyprland
      fi
    '';
  };
}
