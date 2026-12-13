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
    promptInit = ''
      export PS1='\[\e[32m\]\u\[\e[32m\]@\[\e[32m\]\h\[\e[0m\] \[\e[34m\]\w\[\e[97m\] \$ '
    '';
  };
}
